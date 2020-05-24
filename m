From: "Puck Meerburg" <puck@puck.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/stage-1: Add helper function for password requests
Date: Sun, 24 May 2020 16:18:56 +0000
Message-ID: <88789.patch.c7efbe10a64e@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789/commits/c7efbe10a64ebafeb6e4bb28f1e04633b39fac6d
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using Plymouth, it's possible to have a graphical interface for
requesting passwords and showing boot info. To accomodate this, we add
a hook that allows other stage-1 code to seamlessly use this when
available.
---
 nixos/modules/system/boot/stage-1-init.sh | 26 ++++++++++++++++++-----
 nixos/modules/system/boot/stage-1.nix     | 10 ++++++++-
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 607aec87f01e..b97a5035f41a 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -62,11 +62,6 @@ EOF
 trap 'fail' 0
 
 
-# Print a greeting.
-echo
-echo "[1;32m<<< NixOS Stage 1 >>>[0m"
-echo
-
 # Make several required directories.
 mkdir -p /etc/udev
 touch /etc/fstab # to shut up mount
@@ -116,6 +111,23 @@ source @earlyMountScript@
 mkdir -p /tmp
 mkfifo /tmp/stage-1-init.log.fifo
 logOutFd=8 && logErrFd=9
+
+# askPassword <prompt>
+askPassword() {
+    # Ensure that we don't reset the echo flag.
+    curStatus=$(stty -g)
+    stty -echo
+
+    printf "%s" "$1" >&2
+    IFS= read -r password
+    printf "\n" >&2
+
+    stty "$curStatus"
+    printf "%s" "$password"
+}
+
+@preLogCommands@
+
 eval "exec $logOutFd>&1 $logErrFd>&2"
 if test -w /dev/kmsg; then
     tee -i < /tmp/stage-1-init.log.fifo /proc/self/fd/"$logOutFd" | while read -r line; do
@@ -129,6 +141,10 @@ else
 fi
 exec > /tmp/stage-1-init.log.fifo 2>&1
 
+# Print a greeting.
+echo
+echo -e "\e[1;3m<<< NixOS Stage 1 >>>\e[0m"
+echo
 
 # Process the kernel command line.
 export stage2Init=/init
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index dfd158e2d75f..dbc757dcea73 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -280,7 +280,7 @@ let
     inherit (config.system.build) earlyMountScript;
 
     inherit (config.boot.initrd) checkJournalingFS
-      preLVMCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands kernelModules;
+      preLVMCommands preLogCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands kernelModules;
 
     resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}")
                     (filter (sd: hasPrefix "/dev/" sd.device && !sd.randomEncryption.enable
@@ -438,6 +438,14 @@ in
       '';
     };
 
+    boot.initrd.preLogCommands = mkOption {
+      default = "";
+      type = types.lines;
+      description = ''
+        Shell commands to be executed immediately before setting up logging.
+      '';
+    };
+
     boot.initrd.preDeviceCommands = mkOption {
       default = "";
       type = types.lines;
