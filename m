From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: some http3 module fixes
Date: Sat, 20 Nov 2021 19:24:07 +0000
Message-ID: <121880.c974699446@nixpkgs.nixlore.dev>
In-Reply-To: <121880@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880#issuecomment-974699446
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optimized patch:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3c5ae36652d..8d3cf043297 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -254,20 +254,19 @@ let
             else defaultListen;

         listenString = { addr, port, ssl, extraParameters ? [], ... }:
-          "listen ${addr}:${toString port} "
-          + optionalString ssl "ssl "
+          (if ssl && vhost.http3 then "
+          # UDP listener for **QUIC+HTTP/3
+          listen ${addr}:${toString port} http3 "
+          + optionalString vhost.default "default_server "
+          + ";" else "")
+          + "
+
+            listen ${addr}:${toString port} "
           + optionalString (ssl && vhost.http2) "http2 "
+          + optionalString ssl "ssl "
           + optionalString vhost.default "default_server "
           + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)
-          + ";"
-          + (if ssl && vhost.http3 then ''
-          # UDP listener for **QUIC+HTTP/3
-          listen ${addr}:${toString port} http3 reuseport;
-          # Advertise that HTTP/3 is available
-          add_header Alt-Svc 'h3=":443"';
-          # Sent when QUIC was used
-          add_header QUIC-Status $quic;
-          '' else "");
+          + ";";

         redirectListen = filter (x: !x.ssl) defaultListen;

@@ -317,6 +316,13 @@ let
             ssl_reject_handshake on;
           ''}

+          ${optionalString (hasSSL && vhost.http3) ''
+            # Advertise that HTTP/3 is available
+            add_header Alt-Svc 'h3=":443"; ma=86400';
+            # Sent when QUIC was used
+            add_header QUIC-Status $quic;
+          ''}
+
           ${mkBasicAuth vhostName vhost}

           ${mkLocations vhost.locations}
```

On one of hosts, you need to necessarily add the parameter `reuseport`. Otherwise, it stops working normally.
```
 curl --http3 --head -4 https://example_site
curl: (56) Failure when receiving data from the peer
```
