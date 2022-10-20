From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Thu, 20 Oct 2022 13:07:10 +0000
Message-ID: <195745.c1285510084@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285510084
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index aa782b4267e..c1aa4850582 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -275,13 +275,18 @@ let
         redirectListen = filter (x: !x.ssl) defaultListen;

         acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
-          location /.well-known/acme-challenge {
+          location = /.well-known/acme-challenge/ {
+            return 404;
+          };
+          location ^~ /.well-known/acme-challenge/ {
+            default_type "text/plain";
+            auth_basic off;
             ${optionalString (vhost.acmeFallbackHost != null) "try_files $uri @acme-fallback;"}
             ${optionalString (vhost.acmeRoot != null) "root ${vhost.acmeRoot};"}
-            auth_basic off;
           }
           ${optionalString (vhost.acmeFallbackHost != null) ''
             location @acme-fallback {
+              default_type "text/plain";
               auth_basic off;
               proxy_pass http://${vhost.acmeFallbackHost};
             }

```
