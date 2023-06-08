From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/boot: Quote variable dereferences and template strings
Date: Thu, 08 Jun 2023 23:09:39 +0000
Message-ID: <236758.patch.c0ea8b635da7@nixpkgs.nixlore.dev>
In-Reply-To: <236758@nixpkgs.nixlore.dev>
References: <236758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236758/commits/c0ea8b635da78d193555c2ecd53caa9f4ad3075c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for those which are explicitly word split.

As recommended by ShellCheck <https://www.shellcheck.net/wiki/SC2046>.
---
 nixos/modules/system/boot/stage-1-init.sh | 34 +++++++++++------------
 nixos/modules/system/boot/stage-2-init.sh |  2 +-
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index cdebffc3beef..900d86d11c15 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -12,14 +12,14 @@ info() {
 
 export LD_LIBRARY_PATH=@extraUtils@/lib
 export PATH=@extraUtils@/bin
-ln -s @extraUtils@/bin /bin
+ln -s "@extraUtils@/bin" /bin
 # hardcoded in util-linux's mount helper search path `/run/wrappers/bin:/run/current-system/sw/bin:/sbin`
-ln -s @extraUtils@/bin /sbin
+ln -s "@extraUtils@/bin" /sbin
 
 # Copy the secrets to their needed location
 if [ -d "@extraUtils@/secrets" ]; then
     for secret in $(cd "@extraUtils@/secrets"; find . -type f); do
-        mkdir -p $(dirname "/$secret")
+        mkdir -p "$(dirname "/$secret")"
         ln -s "@extraUtils@/secrets/$secret" "$secret"
     done
 fi
@@ -146,7 +146,7 @@ specialMount() {
   chmod 0755 "$mountPoint"
   mount -n -t "$fsType" -o "$options" "$device" "$mountPoint"
 }
-source @earlyMountScript@
+source "@earlyMountScript@"
 
 # Copy initrd secrets from /.initrd-secrets to their actual destinations
 if [ -d "/.initrd-secrets" ]; then
@@ -155,7 +155,7 @@ if [ -d "/.initrd-secrets" ]; then
     # under /.initrd-secrets/
     #
     for secret in $(cd "/.initrd-secrets"; find . -type f); do
-        mkdir -p $(dirname "/$secret")
+        mkdir -p "$(dirname "/$secret")"
         cp "/.initrd-secrets/$secret" "$secret"
     done
 fi
@@ -253,10 +253,10 @@ done
 @setHostId@
 
 # Load the required kernel modules.
-echo @extraUtils@/bin/modprobe > /proc/sys/kernel/modprobe
+echo "@extraUtils@/bin/modprobe" > /proc/sys/kernel/modprobe
 for i in @kernelModules@; do
     info "loading module $(basename $i)..."
-    modprobe $i
+    modprobe "$i"
 done
 
 
@@ -268,9 +268,9 @@ ln -sfn /proc/self/fd/0 /dev/stdin
 ln -sfn /proc/self/fd/1 /dev/stdout
 ln -sfn /proc/self/fd/2 /dev/stderr
 mkdir -p /etc/systemd
-ln -sfn @linkUnits@ /etc/systemd/network
+ln -sfn "@linkUnits@" /etc/systemd/network
 mkdir -p /etc/udev
-ln -sfn @udevRules@ /etc/udev/rules.d
+ln -sfn "@udevRules@" /etc/udev/rules.d
 mkdir -p /dev/.mdadm
 systemd-udevd --daemon
 udevadm trigger --action=add
@@ -526,7 +526,7 @@ fi
 # Try to find and mount the root device.
 mkdir -p $targetRoot
 
-exec 3< @fsInfo@
+exec 3< "@fsInfo@"
 
 while read -u 3 mountPoint; do
     read -u 3 device
@@ -619,7 +619,7 @@ udevadm control --exit
 
 # Reset the logging file descriptors.
 # Do this just before pkill, which will kill the tee process.
-exec 1>&$logOutFd 2>&$logErrFd
+exec 1>&"$logOutFd" 2>&"$logErrFd"
 eval "exec $logOutFd>&- $logErrFd>&-"
 
 # Kill any remaining processes, just to be sure we're not taking any
@@ -656,13 +656,13 @@ if [ ! -e "$targetRoot/$stage2Init" ]; then
     fi
 fi
 
-mkdir -p $targetRoot/proc $targetRoot/sys $targetRoot/dev $targetRoot/run
-chmod 0755 $targetRoot/proc $targetRoot/sys $targetRoot/dev $targetRoot/run
+mkdir -p "$targetRoot/proc" "$targetRoot/sys" "$targetRoot/dev" "$targetRoot/run"
+chmod 0755 "$targetRoot/proc" "$targetRoot/sys" "$targetRoot/dev" "$targetRoot/run"
 
-mount --move /proc $targetRoot/proc
-mount --move /sys $targetRoot/sys
-mount --move /dev $targetRoot/dev
-mount --move /run $targetRoot/run
+mount --move /proc "$targetRoot/proc"
+mount --move /sys "$targetRoot/sys"
+mount --move /dev "$targetRoot/dev"
+mount --move /run "$targetRoot/run"
 
 exec env -i $(type -P switch_root) "$targetRoot" "$stage2Init"
 
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a89e3d817637..61770cc80bf0 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -137,7 +137,7 @@ ln -sfn "$systemConfig" /run/booted-system
 # especially no need to start systemd
 if [ "${IN_NIXOS_SYSTEMD_STAGE1:-}" != true ]; then
     # Reset the logging file descriptors.
-    exec 1>&$logOutFd 2>&$logErrFd
+    exec 1>&"$logOutFd" 2>&"$logErrFd"
     exec {logOutFd}>&- {logErrFd}>&-
 
 
