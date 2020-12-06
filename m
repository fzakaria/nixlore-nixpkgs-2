From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Move partition expanding into stage-1 with fs resize
Date: Sun, 06 Dec 2020 01:04:40 +0000
Message-ID: <106031.patch.47c0020c02a8@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/47c0020c02a8dd8917f80bd1bcad811395b27565
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 29 +++++++++++++++++++++++
 nixos/modules/system/boot/stage-1.nix     |  5 ++++
 nixos/modules/tasks/filesystems.nix       | 16 ++++++++++++-
 3 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index abc1a0af48a6..43f1f0e701a5 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -355,6 +355,35 @@ mountFS() {
 
     checkFS "$device" "$fsType"
 
+    # Optionally expand the filesystem.
+    case $options in
+        *x-nixos.autoexpand*)
+            # Given a device of /dev/disk/by-label/NIXOS_SD
+            # PKNAME will be /dev/mmcblk0
+            # KNAME will be /dev/mmcblk0p1
+            local pname=$(lsblk -npo PKNAME "$device")
+            local kname=$(lsblk -npo KNAME "$device")
+            # strip off the prefix
+            local part=${kname#"$pname"}
+            # strip off p, as in mmcblk0p1
+            part=${part#"p"}
+            echo "expanding $device: $pname, partition $part..."
+
+            # Expand the given partition to the next partition boundary/end of disk
+            # sfdisk usually does the BLKRRPART ioctl to have the kernel re-read
+            # partitions. However, there's a race between that and resizing below
+            echo ",+," | sfdisk -N"$part" --no-reread --no-tell-kernel "$pname"
+
+            # Run partprobe to update the partition table. This is synchronous,
+            # unlike BLKRRPART
+            ls /dev/disk/by-label
+            lsblk "$pname"
+            partprobe "$pname"
+            ls /dev/disk/by-label
+            lsblk "$pname"
+            ;;
+    esac
+
     # Optionally resize the filesystem.
     case $options in
         *x-nixos.autoresize*)
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 0f5787a19210..dfc5e3d8f184 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -109,6 +109,11 @@ let
 
       # Copy some util-linux stuff.
       copy_bin_and_libs ${pkgs.util-linux}/sbin/blkid
+      copy_bin_and_libs ${pkgs.util-linux}/bin/lsblk
+      copy_bin_and_libs ${pkgs.util-linux}/bin/sfdisk
+
+      # Copy partprobe
+      copy_bin_and_libs ${pkgs.parted}/bin/partprobe
 
       # Copy dmsetup and lvm.
       copy_bin_and_libs ${getBin pkgs.lvm2}/bin/dmsetup
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index a055072f9c96..4f8cf2d8da90 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -107,6 +107,17 @@ let
         '';
       };
 
+      autoExpand = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          If set, the partition is grown to the largest contiguous
+          extend possible. This is typically used when writing a
+          disk image to an SD card and growing the root partition
+          on first boot.
+        '';
+      };
+
       noCheck = mkOption {
         default = false;
         type = types.bool;
@@ -124,8 +135,11 @@ let
         # (same here)
         else if config.fsType == "reiserfs" then "-q"
         else null;
+      extraOptions = 
+        optional config.autoResize "x-nixos.autoresize" ++
+        optional config.autoExpand "x-nixos.autoexpand";
     in {
-      options = mkIf config.autoResize [ "x-nixos.autoresize" ];
+      options = mkIf (extraOptions != []) extraOptions;
       formatOptions = mkIf (defaultFormatOptions != null) (mkDefault defaultFormatOptions);
     };
 
