From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: some http3 module fixes
Date: Wed, 17 Nov 2021 16:44:33 +0000
Message-ID: <121880.c971760059@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880#issuecomment-971760059
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 @ajs124 
Option `reuseport` don`t needed. Because of this, the HTTP3 protocol does not work with multiple hosts.

Minimal working configuration without `reuseport`:
```
pid /run/nginx/nginx.pid;
error_log stderr;
daemon off;
events { }
http {
  include /nix/store/qd3g8rk5hx5zkb70idjh6fa12sh6bipg-mailcap-2.1.53/etc/nginx/mime.types;
  include /nix/store/mwibmbkyhimr43bkbrpz9sway6krcniq-nginx-quic/conf/fastcgi.conf;
  include /nix/store/mwibmbkyhimr43bkbrpz9sway6krcniq-nginx-quic/conf/uwsgi_params;
  default_type application/octet-stream;
  ssl_protocols TLSv1.2 TLSv1.3;
  ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-G>
  client_max_body_size 10m;
  server_tokens off;

  server {
    listen 0.0.0.0:443 http3;
    listen 0.0.0.0:443 ssl http2;
    server_name test1.local;
    root /var/www/test1;
    ssl_certificate /var/certs/test1.crt;
    ssl_certificate_key /var/certs/test1.key;
  }

  server {
    listen 0.0.0.0:443 http3;
    listen 0.0.0.0:443 ssl http2;
    server_name test2.local;
    root /var/www/test2;
    ssl_certificate /var/certs/test2.crt;
    ssl_certificate_key /var/certs/test2.key;
  }
}
```

Also in the current version of the module, duplicate parameters are created:
```
  server {
    listen 0.0.0.0:443 ssl http2 ;# UDP listener for **QUIC+HTTP/3
    listen 0.0.0.0:443 http3 reuseport;
    # Advertise that HTTP/3 is available
    add_header Alt-Svc 'h3=":443"';
    # Sent when QUIC was used
    add_header QUIC-Status $quic;
    listen [::0]:443 ssl http2 ;# UDP listener for **QUIC+HTTP/3
    listen [::0]:443 http3 reuseport;
    # Advertise that HTTP/3 is available
    add_header Alt-Svc 'h3=":443"';
    # Sent when QUIC was used
    add_header QUIC-Status $quic;
    server_name test1.local ;
```
