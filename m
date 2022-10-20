From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] More nginx acme-related improvements
Date: Thu, 20 Oct 2022 14:39:37 +0000
Message-ID: <196939.patch.25344f44d9e0@nixpkgs.nixlore.dev>
In-Reply-To: <196939@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939/commits/25344f44d9e044cf258cac76f9e3fd09950be444
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the remaining [suggested tweaks](https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1285510084) from an [suggested example config](https://gist.github.com/mingderwang/bdf30ead416c9dc0b29710f864c88517)
---
 nixos/modules/services/web-servers/nginx/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9cbac370612f..62e98bb07004 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -275,16 +275,23 @@ let
         redirectListen = filter (x: !x.ssl) defaultListen;
 
         acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
+          # Hide /acme-challenge subdirectory and return 404 on all requests.
+          # It is somewhat more secure than letting Nginx return 403.
+          location = /.well-known/acme-challenge/ {
+            return 404;
+          }
           # Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
           # We use ^~ here, so that we don't check any regexes (which could
           # otherwise easily override this intended match accidentally).
           location ^~ /.well-known/acme-challenge/ {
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
