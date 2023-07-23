From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/monado: make CAP_SYS_NICE wrapper configurable
Date: Sun, 23 Jul 2023 09:44:19 +0000
Message-ID: <245005.patch.0e585a63e2f2@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005/commits/0e585a63e2f2ae03d658d41ab99cd41c0b0de9c1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/hardware/monado.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 09895bfab2f0..0fb822bb21e8 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -11,7 +11,7 @@ let
 in
 {
   options.services.monado = {
-    enable = mkEnableOption "Monado wrapper and user service";
+    enable = mkEnableOption "Monado user service";
 
     package = mkPackageOption pkgs "monado" { };
 
@@ -26,16 +26,19 @@ in
       default = false;
       example = true;
     };
+
+    highPriority = mkEnableOption "high priority capability for monado-service"
+      // mkOption { default = true; };
   };
 
   config = mkIf cfg.enable {
-    security.wrappers."monado-service" = {
+    security.wrappers."monado-service" = mkIf cfg.highPriority {
       setuid = false;
       owner = "root";
       group = "root";
       # cap_sys_nice needed for asynchronous reprojection
       capabilities = "cap_sys_nice+eip";
-      source = "${cfg.package}/bin/monado-service";
+      source = lib.getExe' cfg.package "monado-service";
     };
 
     services.udev.packages = with pkgs; [ xr-hardware ];
@@ -57,7 +60,10 @@ in
         };
 
         serviceConfig = {
-          ExecStart = "${config.security.wrapperDir}/monado-service";
+          ExecStart =
+            if cfg.highPriority
+            then "${config.security.wrapperDir}/monado-service"
+            else lib.getExe' cfg.package "monado-service";
           Restart = "no";
         };
 
