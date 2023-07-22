From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 23:39:36 +0000
Message-ID: <244933.patch.81236beaac3d@nixpkgs.nixlore.dev>
In-Reply-To: <244933@nixpkgs.nixlore.dev>
References: <244933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244933/commits/81236beaac3d0befa09b85da9443275b0bb88e60
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS module to enable "multiple bootloaders" at the same time.

They all will be installed one by one in the reverse order as they are specified to
let users append new bootloaders from multiple locations.
---
 nixos/modules/module-list.nix                 |  1 +
 .../activation/switch-to-configuration.pl     |  2 +-
 .../modules/system/boot/loader/bootloaders.md | 29 ++++++++
 .../system/boot/loader/bootloaders.nix        | 69 +++++++++++++++++++
 .../generic-extlinux-compatible/default.nix   |  6 +-
 .../modules/system/boot/loader/grub/grub.nix  | 11 ++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 17 +++--
 7 files changed, 122 insertions(+), 13 deletions(-)
 create mode 100644 nixos/modules/system/boot/loader/bootloaders.md
 create mode 100644 nixos/modules/system/boot/loader/bootloaders.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6b6d2487d98..c6e4d2458f6b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1367,6 +1367,7 @@
   ./system/boot/initrd-ssh.nix
   ./system/boot/kernel.nix
   ./system/boot/kexec.nix
+  ./system/boot/loader/bootloaders.nix
   ./system/boot/loader/efi.nix
   ./system/boot/loader/generations-dir/generations-dir.nix
   ./system/boot/loader/generic-extlinux-compatible
diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index cfad64039868..efb01d892550 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -96,7 +96,7 @@ openlog("nixos", "", LOG_USER);
 # Install or update the bootloader.
 if ($action eq "switch" || $action eq "boot") {
     chomp(my $install_boot_loader = <<'EOFBOOTLOADER');
-@installBootLoader@
+@installBootLoader@/bin/nixos-install-bootloader
 EOFBOOTLOADER
     system("$install_boot_loader $toplevel") == 0 or exit 1;
 }
diff --git a/nixos/modules/system/boot/loader/bootloaders.md b/nixos/modules/system/boot/loader/bootloaders.md
new file mode 100644
index 000000000000..a3ec932eb251
--- /dev/null
+++ b/nixos/modules/system/boot/loader/bootloaders.md
@@ -0,0 +1,29 @@
+# Bootloaders in NixOS {#sec-bootloaders}
+
+NixOS has a rich and sophisticated boot story.
+
+There are multiple ways to boot NixOS:
+
+- Direct boot of kernel and initrd, see [QEMU Direct Boot](https://qemu-project.gitlab.io/qemu/system/linuxboot.html) or [LinuxBoot](https://www.linuxboot.org/)
+- Network boot via [iPXE](https://ipxe.org/), [PXE](https://en.wikipedia.org/wiki/Preboot_Execution_Environment)
+- Media boot via CDROMs, DVDs, USBs, SD cards or any "removable media" of the same nature
+  - via UEFI
+  - via legacy BIOS
+  - via a generic-extlinux-compatible configuration file
+
+For each of this option, NixOS may or may not support a specific bootloader backend, for example:
+
+- GRUB supports legacy BIOS and UEFI but not generic-extlinux-compatible configuration files
+- systemd-boot supports only UEFI and relies on a working UEFI implementation for many things
+- generic-extlinux-compatible is useful for systems like Raspberry Pi or similar
+
+## Installing multiple bootloaders at once {#sec-bootloaders-multiple}
+
+NixOS supports installing multiple bootloaders at once, most of the users are interested into installing one bootloader,
+and this is what the NixOS installers will often do.
+
+Nevertheless, there are situations where it is desirable to install multiple bootloaders at once inside of a NixOS system,
+for example:
+
+- an ISO image with GRUB as legacy bootloader and systemd-boot as UEFI bootloader.
+- an image with systemd-boot as UEFI bootloader and generic-extlinux-compatible configuration file for any firmware that does not work with UEFI by default, e.g. U-Boot based system.
diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
new file mode 100644
index 000000000000..a5766e89569f
--- /dev/null
+++ b/nixos/modules/system/boot/loader/bootloaders.nix
@@ -0,0 +1,69 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let
+  cfg = config.boot.loader;
+  foldEnabledBootloaders = fn: start:
+    # Reverse order is a conscious choice to make it so that "last append" is first considered here.
+    # by default.
+    lib.lists.foldl fn start
+      (map (moduleId: cfg.builders.${moduleId}) cfg.enabled);
+in
+{
+  meta = {
+    maintainers = with maintainers; [ raitobezarius ];
+    doc = ./bootloaders.md;
+  };
+
+  # Interface
+  options = {
+    boot.loader.builders = mkOption {
+      type = types.attrsOf (types.submodule ({ ... }: {
+        options = {
+          id = mkOption {
+            type = types.str;
+            description = lib.mdDoc "A string describing the bootloader name";
+          };
+          script = mkOption {
+            type = types.package;
+            description = lib.mdDoc "An executable script that ...";
+          };
+        };
+      }));
+      default = {};
+      example = literalExpression ''{ systemd-boot = finalSystemBootBuilder; }'';
+      internal = true;
+      description = lib.mdDoc ''
+        An attribute set of builder for any potential bootloader.
+        This is set internally by each bootloader with their
+        final system boot builder script.
+      '';
+    };
+    boot.loader.enabled = mkOption {
+      type = types.listOf (types.enum [ "systemd-boot" "grub" ]); # TODO: this will break the doc evaluation? (builtins.attrNames cfg.builders));
+      default = [ ];
+      example = [ "systemd-boot" ];
+      description = lib.mdDoc ''
+        This option allows you to specify multiple bootloaders in NixOS which
+        will be installed in the reverse order.
+
+        The bootloaders will NOT be loaded in the order specified.
+      '';
+    };
+  };
+
+  # Implementation
+  config = {
+    system.build = let
+      composedInnerBuilderScript =
+        foldEnabledBootloaders (script: builder: ''
+            # Installation procedure for ${builder.id}
+            ${builder.script} "$@"
+        '') "";
+    in
+      {
+      installBootLoader = pkgs.writeShellScriptBin "nixos-install-bootloader" composedInnerBuilderScript;
+      boot.loader.id = foldEnabledBootloaders (builder: previousId: "${previousId}-${builder.id}") "";
+    };
+  };
+}
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 5ef3c5cd52a8..d61faf1ba56d 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -74,8 +74,10 @@ in
       + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
   in
     mkIf cfg.enable {
-      system.build.installBootLoader = "${builder} ${builderArgs} -c";
-      system.boot.loader.id = "generic-extlinux-compatible";
+      boot.loader.builders.generic-extlinux-compatible = {
+        id = "generic-extlinux-compatible";
+        script = "${builder} ${builderArgs} -c";
+      };
 
       boot.loader.generic-extlinux-compatible.populateCmd = "${populateBuilder} ${builderArgs}";
     };
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 66b54155fbfb..b02bfed13205 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -665,7 +665,10 @@ in
         echo -n "$configurationName" > $out/configuration-name
       '';
 
-      system.build.installBootLoader =
+      system.build.grub = grub;
+      boot.loader.builders.grub = {
+        id = "grub";
+        script =
         let
           install-grub-pl = pkgs.substituteAll {
             src = ./install-grub.pl;
@@ -686,11 +689,7 @@ in
         ${perl}/bin/perl ${install-grub-pl} ${grubConfig args} $@
       '') + cfg.extraInstallCommands);
 
-      system.build.grub = grub;
-
-      # Common attribute for boot loaders so only one of them can be
-      # set at once.
-      system.boot.loader.id = "grub";
+      };
 
       environment.systemPackages = optional (grub != null) grub;
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 8a3e89e5888b..c97add1564ce 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -82,6 +82,14 @@ in {
       description = lib.mdDoc "Whether to enable the systemd-boot (formerly gummiboot) EFI boot manager";
     };
 
+    finalBuilder = mkOption {
+      internal = true;
+      type = types.package;
+      description = lib.mdDoc ''
+        The final builder script to install this bootloader.
+        '';
+    };
+
     editor = mkOption {
       default = true;
 
@@ -302,11 +310,12 @@ in {
       })
     ];
 
-    system = {
-      build.installBootLoader = finalSystemdBootBuilder;
-
-      boot.loader.id = "systemd-boot";
+    boot.loader.builders.systemd-boot = {
+      id = "systemd-boot";
+      script = finalSystemdBootBuilder;
+    };
 
+    system = {
       requiredKernelConfig = with config.lib.kernelConfig; [
         (isYes "EFI_STUB")
       ];
