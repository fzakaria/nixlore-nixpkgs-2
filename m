From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos: Use bootlogd in stage-1
Date: Fri, 14 May 2021 21:12:50 +0000
Message-ID: <123039.patch.ba059150963f@nixpkgs.nixlore.dev>
In-Reply-To: <123039@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039/commits/ba059150963fdd229ec2dc4e84c06ebd974f37a7
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This obsoletes #42255.

bootlogd is both a console multiplexer, and console logger. This allows
us to drop the fiddly redirecting we were doing in shell script, and
ensures each console= parameters on the kernel command-line gets the
stage-1 output.

This also gives us *way earlier* stage-1 logging than before.
---
 nixos/modules/system/boot/stage-1-init.sh | 44 ++++++++++-------------
 nixos/modules/system/boot/stage-1.nix     |  3 ++
 2 files changed, 22 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index ddaf985878e0..b79873d900e5 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -15,6 +15,21 @@ export LD_LIBRARY_PATH=@extraUtils@/lib
 export PATH=@extraUtils@/bin
 ln -s @extraUtils@/bin /bin
 
+
+# `-f true` to force bootlogd to fork itself. bootlogd will only fork once it's ready to consume logs.  Otherwise it could skip the first few lines.
+# `-p` ensures required mount points are mounted.
+# `-l` logs to /dev/kmsg too
+# `-l ...` is monitored, and logging will start once the file is made available.
+bootlogd -f true -p -k -l /run/log/stage-1-init.log
+
+
+# Print a greeting.
+# When changing this, verify `tests/boot-stage1.nix` still works.
+info
+info "[1;32m<<< NixOS Stage 1 >>>[0m"
+info
+
+
 # Copy the secrets to their needed location
 if [ -d "@extraUtils@/secrets" ]; then
     for secret in $(cd "@extraUtils@/secrets"; find . -type f); do
@@ -69,11 +84,6 @@ EOF
 trap 'fail' 0
 
 
-# Print a greeting.
-info
-info "[1;32m<<< NixOS Stage 1 >>>[0m"
-info
-
 # Make several required directories.
 mkdir -p /etc/udev
 touch /etc/fstab # to shut up mount
@@ -119,22 +129,10 @@ specialMount() {
 }
 source @earlyMountScript@
 
-# Log the script output to /dev/kmsg or /run/log/stage-1-init.log.
-mkdir -p /tmp
-mkfifo /tmp/stage-1-init.log.fifo
-logOutFd=8 && logErrFd=9
-eval "exec $logOutFd>&1 $logErrFd>&2"
-if test -w /dev/kmsg; then
-    tee -i < /tmp/stage-1-init.log.fifo /proc/self/fd/"$logOutFd" | while read -r line; do
-        if test -n "$line"; then
-            echo "<7>stage-1-init: [$(date)] $line" > /dev/kmsg
-        fi
-    done &
-else
-    mkdir -p /run/log
-    tee -i < /tmp/stage-1-init.log.fifo /run/log/stage-1-init.log &
-fi
-exec > /tmp/stage-1-init.log.fifo 2>&1
+
+# Kick-off bootlogd's log
+mkdir -p /run/log
+touch /run/log/stage-1-init.log
 
 
 # Process the kernel command line.
@@ -587,10 +585,6 @@ fi
 # Stop udevd.
 udevadm control --exit
 
-# Reset the logging file descriptors.
-# Do this just before pkill, which will kill the tee process.
-exec 1>&$logOutFd 2>&$logErrFd
-eval "exec $logOutFd>&- $logErrFd>&-"
 
 # Kill any remaining processes, just to be sure we're not taking any
 # with us into stage 2. But keep storage daemons like unionfs-fuse.
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index d606d473d91e..6cc991c29546 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -137,6 +137,9 @@ let
         copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
       ''}
 
+      # Copy bootlogd
+      copy_bin_and_libs ${pkgs.bootlogd}/bin/bootlogd
+
       # Copy secrets if needed.
       #
       # TODO: move out to a separate script; see #85000.
