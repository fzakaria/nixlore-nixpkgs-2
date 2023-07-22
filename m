From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/system/boot/bootloaders: init
Date: Sat, 22 Jul 2023 20:41:27 +0000
Message-ID: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/9e39d7d98c741660633128eb5c06ebff947e35df
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS module to enable "multiple bootloaders" at the same time.

They all will be installed one by one in the reverse order as they are specified to
let users append new bootloaders from multiple locations.
---
 nixos/modules/system/activation/top-level.nix |  2 +-
 .../system/boot/loader/bootloaders.nix        | 31 ++++++++++++++++---
 nixos/modules/virtualisation/containers.nix   |  2 ++
 .../virtualisation/nixos-containers.nix       |  1 +
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 1f9ad570db7d..6a4da9dc4d9c 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -31,7 +31,7 @@ let
 
       cp "$extraDependenciesPath" "$out/extra-dependencies"
 
-      ${optionalString (!config.boot.isContainer && config.boot.bootspec.enable) ''
+      ${optionalString (config.boot.enable && config.boot.bootspec.enable) ''
         ${config.boot.bootspec.writer}
         ${optionalString config.boot.bootspec.enableValidation
           ''${config.boot.bootspec.validator} "$out/${config.boot.bootspec.filename}"''}
diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
index 3a7df352de55..6715703ae40a 100644
--- a/nixos/modules/system/boot/loader/bootloaders.nix
+++ b/nixos/modules/system/boot/loader/bootloaders.nix
@@ -14,6 +14,17 @@ in
   };
 
   options = {
+    boot.enable = mkOption {
+      type = types.bool;
+      default = true;
+      internal = true;
+      description = lib.mdDoc ''
+        A NixOS system usually needs a boot mechanism.
+
+        In contexts of direct boot, be it via QEMU or containers, this is not required.
+        This option is present for an escape hatch for advanced users.
+      '';
+    };
     boot.loaderId = mkOption {
       type = types.str;
       default = foldEnabledBootloaders (builder: previousId: "${previousId}.${builder.id}") "";
@@ -26,14 +37,24 @@ in
     };
   };
 
-  config = {
+  config = mkIf config.boot.enable {
     assertions = [
       {
         assertion = builtins.length (builtins.attrValues enabledBootloaders) > 0;
-        message = ''A NixOS system require a bootloader setup to be built.
-          Consider enabling the direct bootloader if you are booted via external means, e.g. QEMU, containers.
-          Or, use one of the standard available bootloader.
-          '';
+        message = ''
+          A NixOS system requires an explicit boot method.
+
+          If you are on a UEFI-based system, consider enabling `boot.loader.systemd-boot`.
+          If you are on a BIOS-based system, consider enabling `boot.loader.grub`.
+
+          If you are on an embedded system, you can look if you support extlinux configuration files
+          and enable `boot.loader.generic-extlinux-compatible`. This is often provided by Das U-Boot.
+
+          Otherwise, you may need a custom bootloader.
+
+          If you are on a system that does not require boot assistance, i.e. you are direct booted via external means,
+          consider using `boot.loader.enable` which will turn off this error.
+        '';
       }
     ];
 
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 3e33cabf2660..d146412f6f35 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -112,6 +112,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    # Containers does not require booting mechanisms.
+    boot.enable = false;
 
     virtualisation.containers.containersConf.cniPlugins = [ pkgs.cni-plugins ];
 
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index d4fa707b2dd5..fa3249694d88 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -493,6 +493,7 @@ in
                                     else { inherit (host.config.nixpkgs) localSystem; }
                           ;
                           boot.isContainer = true;
+                          boot.enable = false;
                           networking.hostName = mkDefault name;
                           networking.useDHCP = false;
                           assertions = [
