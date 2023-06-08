From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/boot: Quote assignment values for clarity
Date: Thu, 08 Jun 2023 23:09:37 +0000
Message-ID: <236758.patch.af912e8923ad@nixpkgs.nixlore.dev>
In-Reply-To: <236758@nixpkgs.nixlore.dev>
References: <236758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236758/commits/af912e8923ada2488236e362abae49e63b90d904
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes issues detected by ShellCheck
<https://github.com/koalaman/shellcheck/wiki/SC1097>.
---
 nixos/modules/system/boot/stage-1-init.sh | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 39737a1f9fdd..61b1d4af3d5d 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -184,21 +184,21 @@ export stage2Init=/init
 for o in $(cat /proc/cmdline); do
     case $o in
         console=*)
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             params=$2
-            set -- $(IFS=,; echo $params)
+            set -- $(IFS=','; echo $params)
             console=$1
             ;;
         init=*)
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             stage2Init=$2
             ;;
         boot.persistence=*)
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             persistence=$2
             ;;
         boot.persistence.opt=*)
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             persistence_opt=$2
             ;;
         boot.trace|debugtrace)
@@ -227,7 +227,7 @@ for o in $(cat /proc/cmdline); do
             # If a root device is specified on the kernel command
             # line, make it available through the symlink /dev/root.
             # Recognise LABEL= and UUID= to support UNetbootin.
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             if [ $2 = "LABEL" ]; then
                 root="/dev/disk/by-label/$3"
             elif [ $2 = "UUID" ]; then
@@ -243,7 +243,7 @@ for o in $(cat /proc/cmdline); do
         findiso=*)
             # if an iso name is supplied, try to find the device where
             # the iso resides on
-            set -- $(IFS==; echo $o)
+            set -- $(IFS='='; echo $o)
             isoPath=$2
             ;;
     esac
@@ -386,7 +386,7 @@ mountFS() {
     fi
 
     # Filter out x- options, which busybox doesn't do yet.
-    local optionsFiltered="$(IFS=,; for i in $options; do if [ "${i:0:2}" != "x-" ]; then echo -n $i,; fi; done)"
+    local optionsFiltered="$(IFS=','; for i in $options; do if [ "${i:0:2}" != "x-" ]; then echo -n $i,; fi; done)"
     # Prefix (lower|upper|work)dir with /mnt-root (overlayfs)
     local optionsPrefixed="$( echo "$optionsFiltered" | sed -E 's#\<(lowerdir|upperdir|workdir)=#\1=/mnt-root#g' )"
 
