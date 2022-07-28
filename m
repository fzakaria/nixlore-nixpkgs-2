From: "Radu Andries" <me@admiral0.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: add defaultPort and defaultSSLPort options
Date: Thu, 28 Jul 2022 21:31:20 +0000
Message-ID: <183492.patch.0bd5e7bc96da@nixpkgs.nixlore.dev>
In-Reply-To: <183492@nixpkgs.nixlore.dev>
References: <183492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183492/commits/0bd5e7bc96da093f4513aefa90d2e0c7a6b12331
X-GitHub-Login: admiral0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These options allow to specify the default ports for Nginx for all
the vhosts - allowing for example to use openvpn's portshare feature

Signed-off-by: Radu Andries <me@admiral0.it>
---
 .../services/web-servers/nginx/default.nix    | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 5ccbaf77481b..813a2cd410bb 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -246,8 +246,8 @@ let
           if vhost.listen != [] then vhost.listen
           else
             let addrs = if vhost.listenAddresses != [] then vhost.listenAddresses else cfg.defaultListenAddresses;
-            in optionals (hasSSL || vhost.rejectSSL) (map (addr: { inherit addr; port = 443; ssl = true; }) addrs)
-              ++ optionals (!onlySSL) (map (addr: { inherit addr; port = 80; ssl = false; }) addrs);
+            in optionals (hasSSL || vhost.rejectSSL) (map (addr: { inherit addr; port = cfg.defaultSSLPort; ssl = true; }) addrs)
+              ++ optionals (!onlySSL) (map (addr: { inherit addr; port = cfg.defaultPort; ssl = false; }) addrs);
 
         hostListen =
           if vhost.forceSSL
@@ -446,6 +446,24 @@ in
         ";
       };
 
+      defaultSSLPort = mkOption {
+        type = types.port;
+        default = 443;
+        example = literalExpression ''443'';
+        description = "
+          Default SSL port for the server
+        ";
+      };
+
+      defaultPort = mkOption {
+        type = types.port;
+        default = 80;
+        example = literalExpression ''80'';
+        description = "
+          Default port for the server
+        ";
+      };
+
       package = mkOption {
         default = pkgs.nginxStable;
         defaultText = literalExpression "pkgs.nginxStable";
