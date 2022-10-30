From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/generations-dir: create relative symlinks when copyKernels
Date: Sun, 30 Oct 2022 22:34:37 +0000
Message-ID: <198728.patch.d2f5dccdf3bf@nixpkgs.nixlore.dev>
In-Reply-To: <198728@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728/commits/d2f5dccdf3bf02ca3959b6edd7cd012699b4c88a
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When /boot is on a separate partition, absolute symlinks can break boot
loaders that assume the partition is mounted at /. For example, U-Boot's
ext2load command follows the relative symlinks correctly but fails to
follow the absolute symlink.
---
 .../loader/generations-dir/generations-dir-builder.sh  | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
index 041fd905fed1..1a23a659a86d 100644
--- a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
+++ b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
@@ -57,17 +57,19 @@ addEntry() {
 
     local kernel=$(readlink -f $path/kernel)
     local initrd=$(readlink -f $path/initrd)
+    local extraLnArgs=""
 
     if test -n "@copyKernels@"; then
         copyToKernelsDir $kernel; kernel=$result
         copyToKernelsDir $initrd; initrd=$result
+        extraLnArgs="-r"
     fi
 
     mkdir -p $outdir
     ln -sf $(readlink -f $path) $outdir/system
     ln -sf $(readlink -f $path/init) $outdir/init
-    ln -sf $initrd $outdir/initrd
-    ln -sf $kernel $outdir/kernel
+    ln -sf $extraLnArgs $initrd $outdir/initrd
+    ln -sf $extraLnArgs $kernel $outdir/kernel
 
     if test $(readlink -f "$path") = "$default"; then
       cp "$kernel" /boot/nixos-kernel
@@ -78,8 +80,8 @@ addEntry() {
       # ln -sfT: overrides target even if it exists.
       ln -sfT $(readlink -f $path) /boot/default/system
       ln -sfT $(readlink -f $path/init) /boot/default/init
-      ln -sfT $initrd /boot/default/initrd
-      ln -sfT $kernel /boot/default/kernel
+      ln -sfT $extraLnArgs $initrd /boot/default/initrd
+      ln -sfT $extraLnArgs $kernel /boot/default/kernel
     fi
 }
 
