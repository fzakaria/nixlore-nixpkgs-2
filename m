From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic-extlinux-compatible: add copyKernels option
Date: Tue, 05 Jul 2022 00:38:05 +0000
Message-ID: <180182.patch.709c7651bd78@nixpkgs.nixlore.dev>
In-Reply-To: <180182@nixpkgs.nixlore.dev>
References: <180182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180182/commits/709c7651bd78e708904d2c44d51c80422bce7f97
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to disable copying kernels, initrds and device trees to the
target directory (/boot). On most systems these days, extlinux.conf is on the
root partition and there is no need to copy files out of the store. With this
patch, the files are still copied by default to maintain backwards
compatibility.
---
 .../generic-extlinux-compatible/default.nix   | 11 ++++++++-
 .../extlinux-conf-builder.sh                  | 23 +++++++++++++------
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 41c4ba88996e..14dd33fbfb92 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -99,6 +99,14 @@ in
         '';
       };
 
+      copyKernels = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Whether the builder should copy kernels, initial ramdisks and device
+          trees to `/boot`.
+        '';
+      };
     };
   };
 
@@ -107,7 +115,8 @@ in
       builderArgs =
         "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
         + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
-        + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
+        + lib.optionalString (!cfg.useGenerationDeviceTree) " -r"
+        + lib.optionalString cfg.copyKernels " -k";
       installBootLoader = pkgs.writeScript "install-extlinux-conf.sh" (
         ''
           #!${pkgs.runtimeShell}
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 5601c30827d6..b0e05a88b700 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -5,7 +5,7 @@ shopt -s nullglob
 export PATH=/empty:@path@
 
 usage() {
-    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>] [-r]" >&2
+    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>] [-r] [-k]" >&2
     exit 1
 }
 
@@ -14,8 +14,9 @@ menu=1                  # Enable menu by default
 default=                # Default configuration
 target=/boot            # Target directory
 numGenerations=0        # Number of other generations to include in the menu
+copyKernels=            # Whether to copy kernel, initrd and DTB to target directory
 
-while getopts "t:c:d:g:n:r" opt; do
+while getopts "t:c:d:g:n:r:k" opt; do
     case "$opt" in
         t) # U-Boot interprets '0' as infinite
             if [ "$OPTARG" -lt 0 ]; then
@@ -36,6 +37,7 @@ while getopts "t:c:d:g:n:r" opt; do
         g) numGenerations="$OPTARG" ;;
         n) dtbName="$OPTARG" ;;
         r) noDeviceTree=1 ;;
+        k) copyKernels=1 ;;
         \?) usage ;;
     esac
 done
@@ -58,6 +60,13 @@ declare -A filesCopied
 copyToKernelsDir() {
     local src=$(readlink -f "$1")
     local dst="$target/nixos/$(cleanName $src)"
+
+    # No-op if copying kernels is disabled
+    if [ -z "$copyKernels" ]; then
+      result="$src";
+      return
+    fi
+
     # Don't copy the file if $dst already exists.  This means that we
     # have to create $dst atomically to prevent partially copied
     # kernels or initrd if this script is ever interrupted.
@@ -67,7 +76,7 @@ copyToKernelsDir() {
         mv $dstTmp $dst
     fi
     filesCopied[$dst]=1
-    result=$dst
+    result="../nixos/$(basename "$dst")"
 }
 
 # Copy its kernel, initrd and dtbs to $target/nixos, and echo out an
@@ -100,8 +109,8 @@ addEntry() {
     else
         echo "  MENU LABEL NixOS - Configuration $tag ($timestamp - $nixosLabel)"
     fi
-    echo "  LINUX ../nixos/$(basename $kernel)"
-    echo "  INITRD ../nixos/$(basename $initrd)"
+    echo "  LINUX $kernel"
+    echo "  INITRD $initrd"
     echo "  APPEND init=$path/init $extraParams"
 
     if [ -n "$noDeviceTree" ]; then
@@ -111,9 +120,9 @@ addEntry() {
     if [ -d "$dtbDir" ]; then
         # if a dtbName was specified explicitly, use that, else use FDTDIR
         if [ -n "$dtbName" ]; then
-            echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}"
+            echo "  FDT $dtbs/${dtbName}"
         else
-            echo "  FDTDIR ../nixos/$(basename $dtbs)"
+            echo "  FDTDIR $dtbs"
         fi
     else
         if [ -n "$dtbName" ]; then
