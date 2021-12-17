From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/stage1: shellcheck fixes
Date: Fri, 17 Dec 2021 23:53:20 +0000
Message-ID: <151143.patch.60a20f90c691@nixpkgs.nixlore.dev>
In-Reply-To: <151143@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143/commits/60a20f90c691072a58343c1871fdc28916372af9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SC2162
---
 nixos/modules/system/boot/stage-1-init.sh | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index e8e32bab6e3c..7dbdede848dc 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 targetRoot=/mnt-root
 console=tty1
@@ -51,7 +52,7 @@ EOF
   *) to ignore the error and continue
 EOF
 
-    read -n 1 reply
+    read -r -n 1 reply
 
     if [ -n "$allowShell" -a "$reply" = f ]; then
         exec setsid @shell@ -c "exec @shell@ < /dev/$console >/dev/$console 2>/dev/$console"
@@ -449,7 +450,7 @@ lustrateRoot () {
 
     echo
     echo "Restoring selected impurities:"
-    while read -u 4 keeper; do
+    while read -r -u 4 keeper; do
         dirname="$(dirname "$keeper")"
         mkdir -m 0755 -p "$root/$dirname"
         cp -av "$root/old-root/$keeper" "$root/$keeper"
@@ -513,10 +514,10 @@ mkdir -p $targetRoot
 
 exec 3< @fsInfo@
 
-while read -u 3 mountPoint; do
-    read -u 3 device
-    read -u 3 fsType
-    read -u 3 options
+while read  -r -u 3 mountPoint; do
+    read -r -u 3 device
+    read -r -u 3 fsType
+    read -r -u 3 options
 
     # !!! Really quick hack to support bind mounts, i.e., where the
     # "device" should be taken relative to /mnt-root, not /.  Assume
