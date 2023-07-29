From: =?utf-8?q?G=C3=B6ran_Heinemann?= <goeran@karsdorf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] invoiceplane add port option for caddy
Date: Sat, 29 Jul 2023 14:26:06 +0000
Message-ID: <246056.patch.3b07c1fb291f@nixpkgs.nixlore.dev>
In-Reply-To: <246056@nixpkgs.nixlore.dev>
References: <246056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246056/commits/3b07c1fb291f08f9344219e0e3358fbbc4277ea3
X-GitHub-Login: go3ranh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invoiceplane.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index f419b75cf70f..a226ed129424 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -79,6 +79,12 @@ let
             adjusted as required.
           '';
         };
+        port = mkOption {
+          type = types.int;
+          default = 80;
+          example = 8080;
+          description = lib.mdDoc "Port for Caddy to listen on";
+        };
 
         database = {
           host = mkOption {
@@ -343,7 +349,7 @@ in
     services.caddy = {
       enable = true;
       virtualHosts = mapAttrs' (hostName: cfg: (
-        nameValuePair "http://${hostName}" {
+        nameValuePair "http://${hostName}:${cfg.port}" {
           extraConfig = ''
             root * ${pkg hostName cfg}
             file_server
