From: "3nprob" <3nprob@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.initrd: add fsckOptions option
Date: Mon, 11 Jul 2022 09:13:20 +0000
Message-ID: <181067.patch.69c7da1bcd8c@nixpkgs.nixlore.dev>
In-Reply-To: <181067@nixpkgs.nixlore.dev>
References: <181067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181067/commits/69c7da1bcd8cbe9d90f2ca50e52cbadc24221b3b
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh |  2 +-
 nixos/modules/system/boot/stage-1.nix     | 10 +++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 337064034efb..fbd6f49df8b5 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -320,7 +320,7 @@ checkFS() {
 
     echo "checking $device..."
 
-    fsck -V -a "$device"
+    fsck @fsckOptions@ "$device"
     fsckResult=$?
 
     if test $(($fsckResult | 2)) = $fsckResult; then
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index e35ccff29078..e07a763008c9 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -343,7 +343,7 @@ let
 
     inherit (config.system.build) earlyMountScript;
 
-    inherit (config.boot.initrd) checkJournalingFS verbose
+    inherit (config.boot.initrd) checkJournalingFS fsckOptions verbose
       preLVMCommands preDeviceCommands postDeviceCommands postMountCommands preFailCommands kernelModules;
 
     resumeDevices = map (sd: if sd ? device then sd.device else "/dev/disk/by-label/${sd.label}")
@@ -527,6 +527,14 @@ in
       '';
     };
 
+    boot.initrd.fsckOptions = mkOption {
+      default = "-V -a";
+      type = types.separatedString " ";
+      description = ''
+        Command-line options to pass to <command>fsck</command>.
+      '';
+    };
+
     boot.initrd.preLVMCommands = mkOption {
       default = "";
       type = types.lines;
