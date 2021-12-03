From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] nixos/bootable.nix: Extract module
Date: Fri, 03 Dec 2021 16:06:33 +0000
Message-ID: <148456.patch.8da928c46b6b@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/8da928c46b6b8f0035d03939b6ff0eaa3b31ce08
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/system/activation/bootable.nix  | 72 +++++++++++++++++++
 nixos/modules/system/activation/top-level.nix | 59 +--------------
 3 files changed, 74 insertions(+), 58 deletions(-)
 create mode 100644 nixos/modules/system/activation/bootable.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4213a77f0281..484250d39f30 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1111,6 +1111,7 @@
   ./services/x11/xfs.nix
   ./services/x11/xserver.nix
   ./system/activation/activation-script.nix
+  ./system/activation/bootable.nix
   ./system/activation/system-with-activation.nix
   ./system/activation/top-level.nix
   ./system/boot/binfmt.nix
diff --git a/nixos/modules/system/activation/bootable.nix b/nixos/modules/system/activation/bootable.nix
new file mode 100644
index 000000000000..8fe1fb5ca61e
--- /dev/null
+++ b/nixos/modules/system/activation/bootable.nix
@@ -0,0 +1,72 @@
+{ config, lib, pkgs, ... }:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    optionalString
+    types
+    ;
+
+  kernelPath = "${config.boot.kernelPackages.kernel}/" +
+    "${config.system.boot.loader.kernelFile}";
+  initrdPath = "${config.system.build.initialRamdisk}/" +
+    "${config.system.boot.loader.initrdFile}";
+in
+{
+  options = {
+    system.boot.loader.id = mkOption {
+      internal = true;
+      default = "";
+      description = ''
+        Id string of the used bootloader.
+      '';
+    };
+
+    system.boot.loader.kernelFile = mkOption {
+      internal = true;
+      default = pkgs.stdenv.hostPlatform.linux-kernel.target;
+      defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.linux-kernel.target";
+      type = types.str;
+      description = ''
+        Name of the kernel file to be passed to the bootloader.
+      '';
+    };
+
+    system.boot.loader.initrdFile = mkOption {
+      internal = true;
+      default = "initrd";
+      type = types.str;
+      description = ''
+        Name of the initrd file to be passed to the bootloader.
+      '';
+    };
+  };
+
+  config = {
+    # Containers don't have their own kernel or initrd.  They boot
+    # directly into stage 2.
+    system.systemBuilderCommands = mkIf (!config.boot.isContainer) ''
+      if [ ! -f ${kernelPath} ]; then
+        echo "The bootloader cannot find the proper kernel image."
+        echo "(Expecting ${kernelPath})"
+        false
+      fi
+
+      ln -s ${kernelPath} $out/kernel
+      ln -s ${config.system.modulesTree} $out/kernel-modules
+      ${optionalString (config.hardware.deviceTree.package != null) ''
+        ln -s ${config.hardware.deviceTree.package} $out/dtbs
+      ''}
+
+      echo -n "$kernelParams" > $out/kernel-params
+
+      ln -s ${initrdPath} $out/initrd
+
+      ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
+
+      ln -s ${config.hardware.firmware}/lib/firmware $out/firmware
+
+      echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
+    '';
+  };
+}
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 6161b32dcbbb..66c89760ebff 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -17,38 +17,9 @@ let
       config.specialisation;
 
   systemBuilder =
-    let
-      kernelPath = "${config.boot.kernelPackages.kernel}/" +
-        "${config.system.boot.loader.kernelFile}";
-      initrdPath = "${config.system.build.initialRamdisk}/" +
-        "${config.system.boot.loader.initrdFile}";
-    in ''
+    ''
       mkdir $out
 
-      # Containers don't have their own kernel or initrd.  They boot
-      # directly into stage 2.
-      ${optionalString (!config.boot.isContainer) ''
-        if [ ! -f ${kernelPath} ]; then
-          echo "The bootloader cannot find the proper kernel image."
-          echo "(Expecting ${kernelPath})"
-          false
-        fi
-
-        ln -s ${kernelPath} $out/kernel
-        ln -s ${config.system.modulesTree} $out/kernel-modules
-        ${optionalString (config.hardware.deviceTree.package != null) ''
-          ln -s ${config.hardware.deviceTree.package} $out/dtbs
-        ''}
-
-        echo -n "$kernelParams" > $out/kernel-params
-
-        ln -s ${initrdPath} $out/initrd
-
-        ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
-
-        ln -s ${config.hardware.firmware}/lib/firmware $out/firmware
-      ''}
-
       cp ${config.system.build.bootStage2} $out/init
       substituteInPlace $out/init --subst-var-by systemConfig $out
 
@@ -59,7 +30,6 @@ let
       echo -n "$configurationName" > $out/configuration-name
       echo -n "systemd ${toString config.systemd.package.interfaceVersion}" > $out/init-interface-version
       echo -n "$nixosLabel" > $out/nixos-version
-      echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
 
       mkdir $out/specialisation
       ${concatStringsSep "\n"
@@ -168,33 +138,6 @@ in
       );
     };
 
-    system.boot.loader.id = mkOption {
-      internal = true;
-      default = "";
-      description = ''
-        Id string of the used bootloader.
-      '';
-    };
-
-    system.boot.loader.kernelFile = mkOption {
-      internal = true;
-      default = pkgs.stdenv.hostPlatform.linux-kernel.target;
-      defaultText = literalExpression "pkgs.stdenv.hostPlatform.linux-kernel.target";
-      type = types.str;
-      description = ''
-        Name of the kernel file to be passed to the bootloader.
-      '';
-    };
-
-    system.boot.loader.initrdFile = mkOption {
-      internal = true;
-      default = "initrd";
-      type = types.str;
-      description = ''
-        Name of the initrd file to be passed to the bootloader.
-      '';
-    };
-
     system.copySystemConfiguration = mkOption {
       type = types.bool;
       default = false;
