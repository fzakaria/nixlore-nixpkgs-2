From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 01:21:29 +0000
Message-ID: <178191.patch.80812e93091a@nixpkgs.nixlore.dev>
In-Reply-To: <178191@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191/commits/80812e93091a3d1443c3d158395dd4dd9d30b777
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extlinux-conf-builder.sh unconditionally copies files (kernel, initrd,
etc.) from the nix store to /boot when setting up an extlinux.conf.
If /boot is on the same filesystem as /nix/store, though, there's no
reason to copy, the files can be referenced directly, similar to
config.boot.loader.grub.copyKernels = false.
---
 .../extlinux-conf-builder.sh                  | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 1a0da0050291..80b6a646af93 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -52,7 +52,13 @@ declare -A filesCopied
 
 copyToKernelsDir() {
     local src=$(readlink -f "$1")
-    local dst="$target/nixos/$(cleanName $src)"
+    # Don't copy if on same filesystem, just point to the original.
+    if [[ $(stat -f -c %i $src) = $(stat -f -c %i $target/nixos) ]]; then
+        echo "$src"
+        return
+    fi
+    local reldst="nixos/$(cleanName $src)"
+    local dst="$target/$reldst"
     # Don't copy the file if $dst already exists.  This means that we
     # have to create $dst atomically to prevent partially copied
     # kernels or initrd if this script is ever interrupted.
@@ -62,7 +68,8 @@ copyToKernelsDir() {
         mv $dstTmp $dst
     fi
     filesCopied[$dst]=1
-    result=$dst
+    # Relative path from $target/extlinux/extlinux.conf
+    echo "../$reldst"
 }
 
 # Copy its kernel, initrd and dtbs to $target/nixos, and echo out an
@@ -75,11 +82,11 @@ addEntry() {
         return
     fi
 
-    copyToKernelsDir "$path/kernel"; kernel=$result
-    copyToKernelsDir "$path/initrd"; initrd=$result
+    kernel=$(copyToKernelsDir "$path/kernel")
+    initrd=$(copyToKernelsDir "$path/initrd")
     dtbDir=$(readlink -m "$path/dtbs")
     if [ -e "$dtbDir" ]; then
-        copyToKernelsDir "$dtbDir"; dtbs=$result
+        dtbs=$(copyToKernelsDir "$dtbDir")
     fi
 
     timestampEpoch=$(stat -L -c '%Z' $path)
@@ -95,8 +102,8 @@ addEntry() {
     else
         echo "  MENU LABEL NixOS - Configuration $tag ($timestamp - $nixosLabel)"
     fi
-    echo "  LINUX ../nixos/$(basename $kernel)"
-    echo "  INITRD ../nixos/$(basename $initrd)"
+    echo "  LINUX $kernel"
+    echo "  INITRD $initrd"
     echo "  APPEND init=$path/init $extraParams"
 
     if [ -n "$noDeviceTree" ]; then
@@ -106,9 +113,9 @@ addEntry() {
     if [ -d "$dtbDir" ]; then
         # if a dtbName was specified explicitly, use that, else use FDTDIR
         if [ -n "$dtbName" ]; then
-            echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}"
+            echo "  FDT $dtbs/$dtbName"
         else
-            echo "  FDTDIR ../nixos/$(basename $dtbs)"
+            echo "  FDTDIR $dtbs"
         fi
     else
         if [ -n "$dtbName" ]; then
