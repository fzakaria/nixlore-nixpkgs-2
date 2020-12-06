From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Port pi 4 image to F2FS sd image
Date: Sun, 06 Dec 2020 01:04:44 +0000
Message-ID: <106031.patch.e3203075835d@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/e3203075835dc8a7af59e2e34a4f5a7c70591e41
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/sd-image-raspberrypi4.nix       | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
index 87545e842030..1954722632ba 100644
--- a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
@@ -17,21 +17,13 @@
   boot.consoleLogLevel = lib.mkDefault 7;
 
   sdImage = {
-    firmwareSize = 128;
-    firmwarePartitionName = "NIXOS_BOOT";
     # This is a hack to avoid replicating config.txt from boot.loader.raspberryPi
-    populateFirmwareCommands =
-      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./firmware";
+    populateBootCommands =
+      "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./boot";
     # As the boot process is done entirely in the firmware partition.
     populateRootCommands = "";
   };
 
-  fileSystems."/boot/firmware" = {
-    # This effectively "renames" the attrsOf entry set in sd-image.nix
-    mountPoint = "/boot";
-    neededForBoot = true;
-  };
-
   # the installation media is also the installation target,
   # so we don't want to provide the installation configuration.nix.
   installer.cloneConfig = false;
