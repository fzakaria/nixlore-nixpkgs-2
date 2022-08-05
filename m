From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/boot/tmp: Satisfy nixpkgs-fmt
Date: Fri, 05 Aug 2022 09:59:12 +0000
Message-ID: <185218.patch.6bed96ed752b@nixpkgs.nixlore.dev>
In-Reply-To: <185218@nixpkgs.nixlore.dev>
References: <185218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185218/commits/6bed96ed752baeb337873d0b42d3db7f616cf0c2
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using https://nix-community.github.io/nixpkgs-fmt/, the module was formatted to conform to the style.
---
 nixos/modules/system/boot/tmp.nix | 56 +++++++++++++++++--------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 3702f35d42a3..e9119403d476 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.boot;
-  
+
   tmpOnTmpfsOptions = {
     enable = mkEnableOption "mounting a tmpfs on {file}`/tmp` during boot.";
     size = mkOption {
@@ -32,13 +32,13 @@ in
     };
 
     boot.tmpOnTmpfs = mkOption {
-      type = types.either types.bool ( types.submodule { options = tmpOnTmpfsOptions; } );
+      type = types.either types.bool (types.submodule { options = tmpOnTmpfsOptions; });
       default = {
         enable = false;
         size = "50%";
       };
       description = lib.mdDoc ''
-         Whether to mount a tmpfs on {file}`/tmp` during boot.
+        Whether to mount a tmpfs on {file}`/tmp` during boot.
       '';
     };
 
@@ -55,31 +55,35 @@ in
 
   ###### implementation
 
-  config = let
-    legacy = builtins.isBool cfg.tmpOnTmpfs;
-    tmpOnTmpfs = if legacy then cfg.tmpOnTmpfs else cfg.tmpOnTmpfs.enable;
-    tmpOnTmpfsSize = if legacy then cfg.tmpOnTmpfsSize else cfg.tmpOnTmpfs.size;
-  in {
-    warnings = 
-      optional legacy "Deprecated: boot = { tmpOnTmpfs = …; tmpOnTmpfsSize = …; } should be replaced by boot.tmpOnTmpfs = { enable = …; size = …; }.";
+  config =
+    let
+      legacy = builtins.isBool cfg.tmpOnTmpfs;
+      tmpOnTmpfs = if legacy then cfg.tmpOnTmpfs else cfg.tmpOnTmpfs.enable;
+      tmpOnTmpfsSize = if legacy then cfg.tmpOnTmpfsSize else cfg.tmpOnTmpfs.size;
+    in
+    {
+      warnings =
+        optional legacy "Deprecated: boot = { tmpOnTmpfs = …; tmpOnTmpfsSize = …; } should be replaced by boot.tmpOnTmpfs = { enable = …; size = …; }.";
 
-    # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
-    systemd.mounts = mkIf tmpOnTmpfs [
-      {
-        what = "tmpfs";
-        where = "/tmp";
-        type = "tmpfs";
-        mountConfig.Options = concatStringsSep "," [ "mode=1777"
-                                                     "strictatime"
-                                                     "rw"
-                                                     "nosuid"
-                                                     "nodev"
-                                                     "size=${toString tmpOnTmpfsSize}" ];
-      }
-    ];
+      # When changing remember to update /tmp mount in virtualisation/qemu-vm.nix
+      systemd.mounts = mkIf tmpOnTmpfs [
+        {
+          what = "tmpfs";
+          where = "/tmp";
+          type = "tmpfs";
+          mountConfig.Options = concatStringsSep "," [
+            "mode=1777"
+            "strictatime"
+            "rw"
+            "nosuid"
+            "nodev"
+            "size=${toString tmpOnTmpfsSize}"
+          ];
+        }
+      ];
 
-    systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
+      systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
 
-  };
+    };
 
 }
