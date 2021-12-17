From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] SC1097
Date: Fri, 17 Dec 2021 23:53:25 +0000
Message-ID: <151143.patch.028aca5eff11@nixpkgs.nixlore.dev>
In-Reply-To: <151143@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143/commits/028aca5eff1115726455f842ff64e29cf258e222
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 5da844ff5378..b65b1b8f05a1 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -157,25 +157,25 @@ for o in $(cat /proc/cmdline); do
     # switch_root: can't execute '': No such file or directory
     case $o in
         console=*)
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             params=$2
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS=,; echo $params)
             console=$1
             ;;
         init=*)
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             stage2Init=$2
             ;;
         boot.persistence=*)
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             persistence=$2
             ;;
         boot.persistence.opt=*)
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             persistence_opt=$2
             ;;
@@ -205,7 +205,7 @@ for o in $(cat /proc/cmdline); do
             # If a root device is specified on the kernel command
             # line, make it available through the symlink /dev/root.
             # Recognise LABEL= and UUID= to support UNetbootin.
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             if [ "$2" = "LABEL" ]; then
                 root="/dev/disk/by-label/$3"
@@ -222,7 +222,7 @@ for o in $(cat /proc/cmdline); do
         findiso=*)
             # if an iso name is supplied, try to find the device where
             # the iso resides on
-            # shellcheck disable=SC2046,SC2086
+            # shellcheck disable=SC2046,SC2086,SC1097
             set -- $(IFS==; echo $o)
             isoPath=$2
             ;;
