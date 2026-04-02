#!/bin/bash



rm -rf /mnt/XXXXXX.xyz/*

cp /opt/nginx/ssl/XXXXXX.xyz/privkey.pem /mnt/XXXXXX.xyz/
cp /opt/nginx/ssl/XXXXXX.xyz/fullchain.pem /mnt/XXXXXX.xyz/

chown -R xvpn:xvpn  /mnt/XXXXXX.xyz
chmod 750  /mnt/XXXXXX.xyz
chmod 600  /mnt/XXXXXX.xyz/privkey.pem
chmod 600  /mnt/XXXXXX.xyz/fullchain.pem


systemctl restart xray
