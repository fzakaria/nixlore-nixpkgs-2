From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/tests: fix legacy BIOS tests
Date: Tue, 20 Dec 2022 21:06:43 +0000
Message-ID: <207043.patch.95adc4f5b601@nixpkgs.nixlore.dev>
In-Reply-To: <207043@nixpkgs.nixlore.dev>
References: <207043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207043/commits/95adc4f5b6018d9494e4d11a88a75f03c500a0ce
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix            |  1 +
 nixos/modules/virtualisation/qemu-vm.nix | 30 +++++++++++++++++++-----
 2 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index b06759aaee49..180e8579309e 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -454,6 +454,7 @@ let format' = format; in let
       ${optionalString (fsType == "ext4" && deterministic) ''
         tune2fs -T now ${optionalString deterministic "-U ${rootFSUID}"} -c 0 -i 0 $rootDisk
       ''}
+
       # make systemd-boot find ESP without udev
       mkdir /dev/block
       ln -s /dev/vda1 /dev/block/254:1
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 798c39d5f27d..2b859af96ab7 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -315,14 +315,34 @@ in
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
@@ -868,8 +888,6 @@ in
       optional cfg.writableStore "overlay"
       ++ optional (cfg.qemu.diskInterface == "scsi") "sym53c8xx";
 
-    # TODO: needed? virtualisation.bootDevice = mkDefault (driveDeviceName 1);
-
     virtualisation.additionalPaths = [ config.system.build.toplevel ];
 
     virtualisation.sharedDirectories = {
@@ -1007,10 +1025,10 @@ in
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
