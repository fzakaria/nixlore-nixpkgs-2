From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wordpress: Webserver Caddy default SSL support
Date: Sat, 08 Oct 2022 13:22:48 +0000
Message-ID: <195097.patch.e553dbf4995c@nixpkgs.nixlore.dev>
In-Reply-To: <195097@nixpkgs.nixlore.dev>
References: <195097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195097/commits/e553dbf4995c7355e743278374b91c12f40e91f1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 2 +-
 nixos/tests/wordpress.nix                     | 9 ++++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index d3dda27c3d69..5912aa8f92dd 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -486,7 +486,7 @@ in
     services.caddy = {
       enable = true;
       virtualHosts = mapAttrs' (hostName: cfg: (
-        nameValuePair "http://${hostName}" {
+        nameValuePair "${hostName}" {
           extraConfig = ''
             root    * /${pkg hostName cfg}/share/wordpress
             file_server
diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 416a20aa7fe8..e251005d9574 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -54,7 +54,14 @@ import ./make-test-python.nix ({ pkgs, ... }:
         };
       };
 
-      networking.firewall.allowedTCPPorts = [ 80 ];
+      services.caddy.virtualHosts."site1.local".extraConfig = ''
+        tls internal
+      '';
+      services.caddy.virtualHosts."site2.local".extraConfig = ''
+        tls internal
+      '';
+
+      networking.firewall.allowedTCPPorts = [ 80 443 ];
       networking.hosts."127.0.0.1" = [ "site1.local" "site2.local" ];
     };
   };
