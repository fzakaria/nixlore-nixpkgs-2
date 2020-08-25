From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos boot extra-utils: ensure we use working lvm2
Date: Tue, 25 Aug 2020 14:19:44 +0000
Message-ID: <96290.patch.00c9d1f1f475@nixpkgs.nixlore.dev>
In-Reply-To: <96290@nixpkgs.nixlore.dev>
References: <96290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96290/commits/00c9d1f1f4757535f2e16b1c77b8ec4baecac857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the problem for me, though it's a bit hacky that we basically
re-link cryptsetup to a different lvm2 "version".
The recursion probably isn't needed now, but I think theoretically
it might be useful.

Also show those more results/failures in the build log.
---
 nixos/modules/system/boot/stage-1.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index eee510d2c951..479d27b6fc76 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -158,15 +158,23 @@ let
       cp -pv ${pkgs.stdenv.cc.libc.out}/lib/ld*.so.? $out/lib
 
       # Copy all of the needed libraries
-      find $out/bin $out/lib -type f | while read BIN; do
-        echo "Copying libs for executable $BIN"
-        for LIB in $(${findLibs}/bin/find-libs $BIN); do
+      ensureDeps() {
+        echo "Copying libs for executable $1"
+        for LIB in $(${findLibs}/bin/find-libs "$1"); do
           TGT="$out/lib/$(basename $LIB)"
           if [ ! -f "$TGT" ]; then
             SRC="$(readlink -e $LIB)"
             cp -pdv "$SRC" "$TGT"
+            ensureDeps "$TGT" # otherwise the find might skip deeper dependencies?
           fi
         done
+      }
+      # Hack: unfortunately we have two lvm2 versions in closure and they require
+      # different dependencies, so let's give precedence to the more featureful one.
+      # Note that the order of scanning is impure, depending on /nix/store filesystem.
+      ensureDeps "$out/bin/dmsetup"
+      find "$out/bin" "$out/lib" -type f | while read BIN; do
+        ensureDeps "$BIN"
       done
 
       # Strip binaries further than normal.
@@ -195,8 +203,8 @@ let
       $out/bin/mount --help 2>&1 | grep -q "BusyBox"
       $out/bin/blkid -V 2>&1 | grep -q 'libblkid'
       $out/bin/udevadm --version
-      $out/bin/dmsetup --version 2>&1 | tee -a log | grep -q "version:"
-      LVM_SYSTEM_DIR=$out $out/bin/lvm version 2>&1 | tee -a log | grep -q "LVM"
+      $out/bin/dmsetup --version 2>&1 | tee -a /dev/stderr log | grep -q "version:"
+      LVM_SYSTEM_DIR=$out $out/bin/lvm version 2>&1 | tee -a /dev/stderr log | grep -q "LVM"
       $out/bin/mdadm --version
 
       ${config.boot.initrd.extraUtilsCommandsTest}
