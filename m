From: "Siddhartha" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/qemu-vm: Add ability to configure a disk image with an XBOOTLDR partition
Date: Tue, 10 Oct 2023 15:08:41 +0000
Message-ID: <260241.patch.1c73ecd3d7fc@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241/commits/1c73ecd3d7fc9913d95103d791a5989f0cb336d3
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 29 ++++++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3d7f3ccb62f8..0830af4b2ed6 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -54,9 +54,9 @@ let
 
   };
 
-  selectPartitionTableLayout = { useEFIBoot, useDefaultFilesystems }:
+  selectPartitionTableLayout = { useEFIBoot, useDefaultFilesystems, useXbootldr }:
   if useDefaultFilesystems then
-    if useEFIBoot then "efi" else "legacy"
+    if useEFIBoot then (if useXbootldr then "efixbootldr" else "efi") else "legacy"
   else "none";
 
   driveCmdline = idx: { file, driveExtraOpts, deviceExtraOpts, ... }:
@@ -264,6 +264,8 @@ let
   # Use well-defined and persistent filesystem labels to identify block devices.
   rootFilesystemLabel = "nixos";
   espFilesystemLabel = "ESP"; # Hard-coded by make-disk-image.nix
+  xbootldrFilesystemLabel = "BOOT"; # Hard-coded by make-disk-image.nix
+  bootLabel = if cfg.useXbootldr then xbootldrFilesystemLabel else espFilesystemLabel;
   nixStoreFilesystemLabel = "nix-store";
 
   # The root drive is a raw disk which does not necessarily contain a
@@ -282,7 +284,7 @@ let
     format = "qcow2";
     onlyNixStore = false;
     label = rootFilesystemLabel;
-    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot; };
+    partitionTableType = selectPartitionTableLayout { inherit (cfg) useDefaultFilesystems useEFIBoot; inherit (cfg) useXbootldr; };
     # Bootloader should be installed on the system image only if we are booting through bootloaders.
     # Though, if a user is not using our default filesystems, it is possible to not have any ESP
     # or a strange partition table that's incompatible with GRUB configuration.
@@ -392,8 +394,8 @@ in
     virtualisation.bootPartition =
       mkOption {
         type = types.nullOr types.path;
-        default = if cfg.useEFIBoot then "/dev/disk/by-label/${espFilesystemLabel}" else null;
-        defaultText = literalExpression ''if cfg.useEFIBoot then "/dev/disk/by-label/${espFilesystemLabel}" else null'';
+        default = if cfg.useEFIBoot then "/dev/disk/by-label/${bootLabel}" else null;
+        defaultText = literalExpression ''if cfg.useEFIBoot then "/dev/disk/by-label/${bootLabel}" else null'';
         example = "/dev/disk/by-label/esp";
         description =
           lib.mdDoc ''
@@ -937,6 +939,16 @@ in
           '';
       };
 
+    virtualisation.useXbootldr =
+      mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          lib.mdDoc ''
+            Enable the XBOOTLDR partition for placing boot files instead of the ESP.
+          '';
+      };
+
     virtualisation.useSecureBoot =
       mkOption {
         type = types.bool;
@@ -1241,6 +1253,13 @@ in
           noCheck = true; # fsck fails on a r/o filesystem
         };
       }
+      (lib.optionalAttrs cfg.useXbootldr {
+        "/efi" = {
+          device = "/dev/disk/by-label/${espFilesystemLabel}";
+          fsType = "vfat";
+          noCheck = true; # fsck fails on a r/o filesystem
+        };
+      })
     ];
 
     boot.initrd.systemd = lib.mkIf (config.boot.initrd.systemd.enable && cfg.writableStore) {
