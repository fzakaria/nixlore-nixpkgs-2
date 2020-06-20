From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] treewide: mark things that have to be done
Date: Sat, 20 Jun 2020 11:10:57 +0000
Message-ID: <91160.patch.d1d99eb15887@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/d1d99eb15887cedb0d6dba66e4482c53cb809c1d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 acer/aspire/4810t/default.nix       | 5 +++--
 apple/macbook-pro/10-1/default.nix  | 2 +-
 audio-gd/compass2.nix               | 4 +---
 lenovo/thinkpad/t410/default.nix    | 2 ++
 lenovo/thinkpad/t440p/default.nix   | 1 +
 lenovo/thinkpad/x220/default.nix    | 2 +-
 microsoft/surface-pro/3/default.nix | 1 +
 samsung/np900x3c/default.nix        | 2 ++
 8 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/acer/aspire/4810t/default.nix b/acer/aspire/4810t/default.nix
index f21d630478de..d40b454b3aa4 100644
--- a/acer/aspire/4810t/default.nix
+++ b/acer/aspire/4810t/default.nix
@@ -14,14 +14,15 @@
       "vga=0x317"
       "video=vesafb:ywrap"
 
-      # Important, to disable Kernel Mode Setting for the graphics card
-      # This will allow backlight regulation
+      # Important, disable KMS to fix backlight regulation:
       "nomodeset"
     ];
   };
 
+  # TODO: reverse compat
   hardware.opengl.driSupport = false;
 
+  # TODO: reverse compat
   services.xserver = {
     defaultDepth = lib.mkDefault 24;
   };
diff --git a/apple/macbook-pro/10-1/default.nix b/apple/macbook-pro/10-1/default.nix
index 06e7486fb75f..e029ef21ecac 100644
--- a/apple/macbook-pro/10-1/default.nix
+++ b/apple/macbook-pro/10-1/default.nix
@@ -10,7 +10,7 @@
   boot.loader.systemd-boot.enable = true;
   boot.loader.efi.canTouchEfiVariables = true;
 
-  # TODO: drop
+  # TODO: reverse compat
   hardware.opengl.driSupport32Bit = true;
 
   services.xserver = {
diff --git a/audio-gd/compass2.nix b/audio-gd/compass2.nix
index 6115572588e9..5268c1dab8d1 100644
--- a/audio-gd/compass2.nix
+++ b/audio-gd/compass2.nix
@@ -1,8 +1,6 @@
-{ config, pkgs, ... }:
-
 {
   boot = {
-    extraModprobeConfig = ''
+    extraModprobeConfig = lib.mkDefault ''
       options snd slots=snd_usb_audio,snd-hda-intel
     '';
   };
diff --git a/lenovo/thinkpad/t410/default.nix b/lenovo/thinkpad/t410/default.nix
index 737e91fe0c33..c40801ffc0bc 100644
--- a/lenovo/thinkpad/t410/default.nix
+++ b/lenovo/thinkpad/t410/default.nix
@@ -8,6 +8,8 @@
   ];
 
   boot = {
+    # TODO: this configuration seems to be very aggressive.
+    # Ask @peti if it's stable or not.
     kernelParams = [
       "drm.debug=0"
       "drm.vblankoffdelay=1"
diff --git a/lenovo/thinkpad/t440p/default.nix b/lenovo/thinkpad/t440p/default.nix
index 464c874dc60b..4dd4085794fa 100644
--- a/lenovo/thinkpad/t440p/default.nix
+++ b/lenovo/thinkpad/t440p/default.nix
@@ -10,6 +10,7 @@
     extraModprobeConfig = lib.mkDefault ''
       options bbswitch use_acpi_to_detect_card_state=1
     '';
+    # TODO: probably enable tcsd? Is this line necessary?
     kernelModules = [ "tpm-rng" ];
   };
 }
diff --git a/lenovo/thinkpad/x220/default.nix b/lenovo/thinkpad/x220/default.nix
index e821f966fa51..3cf18e397469 100644
--- a/lenovo/thinkpad/x220/default.nix
+++ b/lenovo/thinkpad/x220/default.nix
@@ -4,7 +4,7 @@
   imports = [
     ../.
     ../../../common/cpu/intel
-    ../../../common/pc/laptop/hdd
+    ../../../common/pc/laptop/hdd # TODO: reverse compat
     ../tp-smapi.nix
   ];
 }
diff --git a/microsoft/surface-pro/3/default.nix b/microsoft/surface-pro/3/default.nix
index 70442e654e9f..a09c60b1f205 100644
--- a/microsoft/surface-pro/3/default.nix
+++ b/microsoft/surface-pro/3/default.nix
@@ -4,5 +4,6 @@
   # to use the type cover in the initrd
   boot.kernelModules = [ "hid-microsoft" ];
 
+  # TODO: reverse compat
   networking.wireless.enable = lib.mkDefault true;
 }
diff --git a/samsung/np900x3c/default.nix b/samsung/np900x3c/default.nix
index 8f19af573037..ced3d7013dd8 100644
--- a/samsung/np900x3c/default.nix
+++ b/samsung/np900x3c/default.nix
@@ -1,3 +1,5 @@
+# TODO: use ../../common/pc/laptop
+
 { lib, ... }:
 
 {
