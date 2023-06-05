From: "Samuel Tam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/azure-{common,image}: support EFI for Generation 2 VMs
Date: Mon, 05 Jun 2023 16:19:56 +0000
Message-ID: <236110.patch.8154ffc57620@nixpkgs.nixlore.dev>
In-Reply-To: <236110@nixpkgs.nixlore.dev>
References: <236110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236110/commits/8154ffc576209a57da45652228b083126ba26df7
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 19 ++++++++++++++++---
 nixos/modules/virtualisation/azure-image.nix  |  9 +++++++++
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index cd1ffdb6cbcc..9be16aac1b6a 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -1,6 +1,9 @@
-{ lib, pkgs, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
+let
+  cfg = config.virtualisation.azureImage;
+in
 {
   imports = [ ../profiles/headless.nix ];
 
@@ -10,10 +13,14 @@ with lib;
   boot.kernelParams = [ "console=ttyS0" "earlyprintk=ttyS0" "rootdelay=300" "panic=1" "boot.panic_on_fail" ];
   boot.initrd.kernelModules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
 
-  # Generate a GRUB menu.
-  boot.loader.grub.device = "/dev/sda";
+  # Generate a GRUB menu when booting in BIOS.
+  boot.loader.grub.device = if cfg.efiSupport then "nodev" else "/dev/sda";
   boot.loader.timeout = 0;
 
+  # Enable GRUB EFI support if requested.
+  boot.loader.grub.efiSupport = mkIf cfg.efiSupport true;
+  boot.loader.grub.efiInstallAsRemovable = mkIf cfg.efiSupport true;
+
   boot.growPartition = true;
 
   # Don't put old configurations in the GRUB menu.  The user has no
@@ -26,6 +33,12 @@ with lib;
     autoResize = true;
   };
 
+  # Mount ESP for EFI support.
+  fileSystems."/boot" = mkIf cfg.efiSupport {
+    device = "/dev/disk/by-label/ESP";
+    fsType = "vfat";
+  };
+
   # Allow root logins only using the SSH key that the user specified
   # at instance creation time, ping client connections to avoid timeouts
   services.openssh.enable = true;
diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 17cfd3938305..76ec622b40ea 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -16,6 +16,14 @@ in
         Size of disk image. Unit is MB.
       '';
     };
+    virtualisation.azureImage.efiSupport = mkOption {
+      type = types.bool;
+      default = !pkgs.stdenv.hostPlatform.isx86;
+      example = true;
+      description = lib.mdDoc ''
+        Whether to enable EFI support for Generation 2 VMs. Defaults to true for non-x86 platforms.
+      '';
+    };
   };
   config = {
     system.build.azureImage = import ../../lib/make-disk-image.nix {
@@ -26,6 +34,7 @@ in
       '';
       configFile = ./azure-config-user.nix;
       format = "raw";
+      partitionTableType = if cfg.efiSupport then "efi" else "legacy";
       inherit (cfg) diskSize;
       inherit config lib pkgs;
     };
