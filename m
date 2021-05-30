From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] amazon-options: add enable option
Date: Sun, 30 May 2021 01:55:01 +0000
Message-ID: <124925.patch.e311d8bbf886@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/e311d8bbf8867072fcaafedd64dc22bfd165a39a
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"amazon-config.nix" also does not import "../profiles/headless.nix", but
enables the headless profile instead

"amazon-image.nix" still has previous functionality
---
 nixos/modules/virtualisation/amazon-config.nix | 18 +++++++++---------
 nixos/modules/virtualisation/amazon-image.nix  |  2 ++
 .../modules/virtualisation/amazon-options.nix  |  2 ++
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-config.nix b/nixos/modules/virtualisation/amazon-config.nix
index cf5c9b0aae4b..9a82a4ba409b 100644
--- a/nixos/modules/virtualisation/amazon-config.nix
+++ b/nixos/modules/virtualisation/amazon-config.nix
@@ -2,8 +2,6 @@
 
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
   cfg = config.ec2;
   metadataFetcher = import ./ec2-metadata-fetcher.nix {
@@ -14,10 +12,9 @@ let
 in
 
 {
-  imports = [ ../profiles/headless.nix ./amazon-init.nix ];
-
-  config = {
+  imports = [ ./amazon-init.nix ];
 
+  config = lib.mkIf cfg.enable {
     assertions = [
       { assertion = cfg.hvm;
         message = "Paravirtualized EC2 instances are no longer supported.";
@@ -29,6 +26,9 @@ in
 
     ec2.metadata.enable = true;
 
+    profiles.headless.enable = true;
+    profiles.headless.serial.enable = true;
+
     boot.growPartition = cfg.hvm;
 
     fileSystems."/" = {
@@ -37,7 +37,7 @@ in
       autoResize = true;
     };
 
-    fileSystems."/boot" = mkIf cfg.efi {
+    fileSystems."/boot" = lib.mkIf cfg.efi {
       device = "/dev/disk/by-label/ESP";
       fsType = "vfat";
     };
@@ -47,7 +47,7 @@ in
     ];
     boot.initrd.kernelModules = [ "xen-blkfront" "xen-netfront" ];
     boot.initrd.availableKernelModules = [ "ixgbevf" "ena" "nvme" ];
-    boot.kernelParams = mkIf cfg.hvm [ "console=ttyS0" "random.trust_cpu=on" ];
+    boot.kernelParams = lib.mkIf cfg.hvm [ "console=ttyS0" "random.trust_cpu=on" ];
 
     # Prevent the nouveau kernel module from being loaded, as it
     # interferes with the nvidia/nvidia-uvm modules needed for CUDA.
@@ -58,7 +58,7 @@ in
     # Generate a GRUB menu.  Amazon's pv-grub uses this to boot our kernel/initrd.
     boot.loader.grub.version = if cfg.hvm then 2 else 1;
     boot.loader.grub.device = if (cfg.hvm && !cfg.efi) then "/dev/xvda" else "nodev";
-    boot.loader.grub.extraPerEntryConfig = mkIf (!cfg.hvm) "root (hd0)";
+    boot.loader.grub.extraPerEntryConfig = lib.mkIf (!cfg.hvm) "root (hd0)";
     boot.loader.grub.efiSupport = cfg.efi;
     boot.loader.grub.efiInstallAsRemovable = cfg.efi;
     boot.loader.timeout = 0;
@@ -138,7 +138,7 @@ in
     services.udev.packages = [ pkgs.ec2-utils ];
 
     # Force getting the hostname from EC2.
-    networking.hostName = mkDefault "";
+    networking.hostName = lib.mkDefault "";
 
     # Always include cryptsetup so that Charon can use it.
     environment.systemPackages = [ pkgs.cryptsetup ];
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 2935e0cb3b4f..aa016946edcc 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -5,4 +5,6 @@
 
 {
   imports = [ ./amazon-config.nix ];
+
+  config.ec2.enable = true;
 }
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 2e807131e938..e2b8e14d301c 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -2,6 +2,8 @@
 {
   options = {
     ec2 = {
+      enable = lib.mkEnableOption "EC2 instance configuration";
+
       hvm = lib.mkOption {
         default = lib.versionAtLeast config.system.stateVersion "17.03";
         internal = true;
