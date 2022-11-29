From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/tests: fix legacy BIOS tests
Date: Tue, 29 Nov 2022 18:30:44 +0000
Message-ID: <203641.patch.98fba754a322@nixpkgs.nixlore.dev>
In-Reply-To: <203641@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641/commits/98fba754a32252ca7f06e9ebfa41f4932a791089
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix            |  5 +---
 nixos/modules/virtualisation/qemu-vm.nix | 30 +++++++++++++++++++-----
 2 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 0d2cfeafcd1b..9d66e6cea865 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -462,6 +462,7 @@ let format' = format; in let
       ${optionalString (fsType == "ext4" && deterministic) ''
         tune2fs -T now ${optionalString deterministic "-U ${rootFSUID}"} -c 0 -i 0 $rootDisk
       ''}
+
       # make systemd-boot find ESP without udev
       mkdir /dev/block
       ln -s /dev/vda1 /dev/block/254:1
@@ -492,10 +493,6 @@ let format' = format; in let
         ${optionalString (config.boot.loader.grub.device != "/dev/vda") ''
             ln -s /dev/vda ${config.boot.loader.grub.device}
         ''}
-        # TODO: needed?
-        # For GRUB 0.97 compatibility
-        mkdir -p /mnt/boot/grub
-        echo '(hd0) /dev/vda' > /mnt/boot/grub/device.map
 
         # Set up core system link, bootloader (sd-boot, GRUB, uboot, etc.), etc.
         NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- /nix/var/nix/profiles/system/bin/switch-to-configuration boot
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 64240c0dd4fe..e02d11fc7c28 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -316,14 +316,34 @@ in
           '';
         };
 
+    virtualisation.bootPartition =
+      mkOption {
+        type = types.nullOr types.path;
+        default = if cfg.useEFIBoot then "${cfg.bootDevice}1" else null;
+        defaultText = literalExpression ''if cfg.useEFIBoot then "''${cfg.bootDevice}1" else null;'';
+        example = "/dev/vda1";
+        description =
+          lib.mdDoc ''
+            The boot partition to be used to mount /boot filesystem.
+            In legacy boots, this should be null.
+            By default, in EFI boot, it is the first partition of the boot device.
+          '';
+      };
+
     virtualisation.rootDevice =
       mkOption {
         type = types.path;
         default =
-          if (cfg.useBootLoader && cfg.bootDevice == options.virtualisation.bootDevice.default)
+          if (cfg.useBootLoader && cfg.useEFIBoot && cfg.useDefaultFilesystems)
           then "${cfg.bootDevice}2"
           else
-            if !cfg.useBootLoader then cfg.bootDevice else null;
+          (
+            if (cfg.useBootLoader && !cfg.useEFIBoot && cfg.useDefaultFilesystems)
+            then
+              "${cfg.bootDevice}1"
+            else
+              null
+          );
         defaultText = ''if (cfg.useBootLoader && !hasPrefix "/dev/mapper/" ''${cfg.bootDevice}) then "''${cfg.bootDevice}2" else cfg.bootDevice;'';
         example = "/dev/vda2";
         description =
@@ -897,8 +917,6 @@ in
       optional cfg.writableStore "overlay"
       ++ optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx";
 
-    # TODO: needed? virtualisation.bootDevice = mkDefault (driveDeviceName 1);
-
     virtualisation.additionalPaths = [ config.system.build.toplevel ];
 
     virtualisation.sharedDirectories = {
@@ -1042,10 +1060,10 @@ in
           neededForBoot = true;
         };
       } //
-      optionalAttrs cfg.useBootLoader {
+      optionalAttrs (cfg.useBootLoader && cfg.bootPartition != null) {
         # see note [Disk layout with `useBootLoader`]
         "/boot" = {
-          device = "${lookupDriveDeviceName "root" cfg.qemu.drives}1"; # 1 for e.g. `vda1`, as created in `systemImage`
+          device = cfg.bootPartition; # 1 for e.g. `vda1`, as created in `systemImage`
           fsType = "vfat";
           noCheck = true; # fsck fails on a r/o filesystem
         };
