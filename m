From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/boot/tmp: Deprecating tmpOnTmpfsSize
Date: Fri, 05 Aug 2022 09:59:11 +0000
Message-ID: <185218.patch.37e3ddb6d2d4@nixpkgs.nixlore.dev>
In-Reply-To: <185218@nixpkgs.nixlore.dev>
References: <185218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185218/commits/37e3ddb6d2d4bd1d59609c0c4f25c29d7dc6398d
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.tmpOnTmpfs and boot.tmpOnTmpfsSize are two options tied and should therefore be one submodule with an enable-option to enable tmpOnTmpfs and a size-option to specify the this, if tmpOnTmpfs is enabled.
---
 nixos/modules/system/boot/tmp.nix | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 1f9431710aec..3702f35d42a3 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -4,6 +4,18 @@ with lib;
 
 let
   cfg = config.boot;
+  
+  tmpOnTmpfsOptions = {
+    enable = mkEnableOption "mounting a tmpfs on {file}`/tmp` during boot.";
+    size = mkOption {
+      type = types.either types.str types.types.ints.positive;
+      default = "50%";
+      description = lib.mdDoc ''
+        Size of tmpfs in percentage.
+        Percentage is defined by systemd.
+      '';
+    };
+  };
 in
 {
 
@@ -20,8 +32,11 @@ in
     };
 
     boot.tmpOnTmpfs = mkOption {
-      type = types.bool;
-      default = false;
+      type = types.either types.bool ( types.submodule { options = tmpOnTmpfsOptions; } );
+      default = {
+        enable = false;
+        size = "50%";
+      };
       description = lib.mdDoc ''
          Whether to mount a tmpfs on {file}`/tmp` during boot.
       '';
@@ -40,10 +55,16 @@ in
 
   ###### implementation
 
-  config = {
+  config = let
+    legacy = builtins.isBool cfg.tmpOnTmpfs;
+    tmpOnTmpfs = if legacy then cfg.tmpOnTmpfs else cfg.tmpOnTmpfs.enable;
+    tmpOnTmpfsSize = if legacy then cfg.tmpOnTmpfsSize else cfg.tmpOnTmpfs.size;
+  in {
+    warnings = 
+      optional legacy "Deprecated: boot = { tmpOnTmpfs = …; tmpOnTmpfsSize = …; } should be replaced by boot.tmpOnTmpfs = { enable = …; size = …; }.";
 
     # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
-    systemd.mounts = mkIf cfg.tmpOnTmpfs [
+    systemd.mounts = mkIf tmpOnTmpfs [
       {
         what = "tmpfs";
         where = "/tmp";
@@ -53,7 +74,7 @@ in
                                                      "rw"
                                                      "nosuid"
                                                      "nodev"
-                                                     "size=${toString cfg.tmpOnTmpfsSize}" ];
+                                                     "size=${toString tmpOnTmpfsSize}" ];
       }
     ];
 
