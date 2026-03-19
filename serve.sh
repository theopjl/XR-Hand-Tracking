#!/bin/bash

# Générer le certificat seulement s'il n'existe pas déjà
if [ ! -f cert.pem ] || [ ! -f key.pem ]; then
  echo "Génération du certificat SSL..."
  openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/CN=localhost"
fi

echo "Serveur HTTPS démarré sur https://0.0.0.0:8443"
python3 -c "
import ssl, http.server
ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
ctx.load_cert_chain('cert.pem', 'key.pem')
server = http.server.HTTPServer(('0.0.0.0', 8443), http.server.SimpleHTTPRequestHandler)
server.socket = ctx.wrap_socket(server.socket, server_side=True)
server.serve_forever()
"
