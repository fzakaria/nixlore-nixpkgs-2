From: =?utf-8?q?G=C3=B6ran_Heinemann?= <goeran@karsdorf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add option to run Caddy on different port
Date: Sat, 29 Jul 2023 14:26:07 +0000
Message-ID: <246056.patch.af51f82d650e@nixpkgs.nixlore.dev>
In-Reply-To: <246056@nixpkgs.nixlore.dev>
References: <246056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246056/commits/af51f82d650e1f1aef9f3ed891bc378a1c8c8730
X-GitHub-Login: go3ranh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make port string

add port to url in settings

convert port to sting

dont print port if it is 80
---
 nixos/modules/services/web-apps/invoiceplane.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index a226ed129424..fe09ce7c0ecf 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -9,7 +9,7 @@ let
   webserver = config.services.${cfg.webserver};
 
   invoiceplane-config = hostName: cfg: pkgs.writeText "ipconfig.php" ''
-    IP_URL=http://${hostName}
+    IP_URL=http://${hostName}${if cfg.port != 80 then ":" + (toString cfg.port) else ""}
     ENABLE_DEBUG=false
     DISABLE_SETUP=false
     REMOVE_INDEXPHP=false
@@ -349,7 +349,7 @@ in
     services.caddy = {
       enable = true;
       virtualHosts = mapAttrs' (hostName: cfg: (
-        nameValuePair "http://${hostName}:${cfg.port}" {
+        nameValuePair "http://${hostName}:${toString cfg.port}" {
           extraConfig = ''
             root * ${pkg hostName cfg}
             file_server
