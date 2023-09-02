From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: enum type for supportedFilesystems
Date: Sat, 02 Sep 2023 22:07:44 +0000
Message-ID: <253003.patch.6110eefc7a1c@nixpkgs.nixlore.dev>
In-Reply-To: <253003@nixpkgs.nixlore.dev>
References: <253003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253003/commits/6110eefc7a1c5c19af350b7bfd69b47284a91e41
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 64 ++++++++++++++++++++++++++++-
 1 file changed, 63 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 7cb2ca23fa417..2aa836b63f2ee 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -251,7 +251,69 @@ in
     boot.supportedFilesystems = mkOption {
       default = [ ];
       example = [ "btrfs" ];
-      type = types.listOf types.str;
+      type = types.listOf (types.enum [
+        "apfs"
+        "autofs"
+        "bcachefs"
+        "bdev"
+        "binder"
+        "binfmt_misc"
+        "bpf"
+        "btrfs"
+        "ceph"
+        "cgroup"
+        "cgroup2"
+        "cifs"
+        "configfs"
+        "cpuset"
+        "debugfs"
+        "devpts"
+        "devtmpfs"
+        "ecryptfs"
+        "efivarfs"
+        "erofs"
+        "exfat"
+        "ext2"
+        "ext3"
+        "ext4"
+        "f2fs"
+        "fuse"
+        "fuseblk"
+        "fusectl"
+        "glusterfs"
+        "hfs"
+        "hfsplus"
+        "hugetlbfs"
+        "jfs"
+        "minix"
+        "mqueue"
+        "msdos"
+        "nfs"
+        "nfs4"
+        "ntfs"
+        "ntfs-3g"
+        "overlayfs"
+        "pipefs"
+        "proc"
+        "pstore"
+        "pvfs2"
+        "qnx4"
+        "ramfs"
+        "reiserfs"
+        "securityfs"
+        "selinuxfs"
+        "sockfs"
+        "squashfs"
+        "sysfs"
+        "tmpfs"
+        "tracefs"
+        "ufs"
+        "unionfs-fuse"
+        "vboxsf"
+        "vfat"
+        "xfs"
+        "zfs"
+      ]);
       description = lib.mdDoc "Names of supported filesystem types.";
     };
 
