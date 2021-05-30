From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] headless-config: add enable option
Date: Sun, 30 May 2021 01:54:57 +0000
Message-ID: <124925.patch.ecaaba03271e@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/ecaaba03271edf8e71a2d4504ec46b222eb8cc8f
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headless-config profile is now part of the module list.

The headless-config profile also now has an option to toggle serial
consoles. This is because some VPS services (like Amazon EC2) allow you
to access your server via a serial console for emergency/recovery
purposes.

The previous "headless.nix" still exists and simply toggles the enable
option.
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/profiles/headless-config.nix | 40 +++++++++++++++-------
 nixos/modules/profiles/headless.nix        |  2 +-
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa4e2ccc46bc..5ebce910a55c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -107,6 +107,7 @@
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/nixops-autoluks.nix
+  ./profiles/headless-config.nix
   ./programs/adb.nix
   ./programs/appgate-sdp.nix
   ./programs/atop.nix
diff --git a/nixos/modules/profiles/headless-config.nix b/nixos/modules/profiles/headless-config.nix
index 4d28217465db..62099932f1a5 100644
--- a/nixos/modules/profiles/headless-config.nix
+++ b/nixos/modules/profiles/headless-config.nix
@@ -1,23 +1,37 @@
 # Common configuration for headless machines (e.g., Amazon EC2
 # instances).
 
-{ lib, ... }:
+{ config, lib, ... }:
 
+let
+  cfg = config.profiles.headless;
+in
 {
-  boot.vesa = false;
+  options.profiles.headless = {
+    enable = lib.mkEnableOption "the headless profile";
 
-  # Don't start a tty on the serial consoles.
-  systemd.services."serial-getty@ttyS0".enable = false;
-  systemd.services."serial-getty@hvc0".enable = false;
-  systemd.services."getty@tty1".enable = false;
-  systemd.services."autovt@".enable = false;
+    serial.enable = lib.mkEnableOption "starting a tty on the serial consoles";
+  };
 
-  # Since we can't manually respond to a panic, just reboot.
-  boot.kernelParams = [ "panic=1" "boot.panic_on_fail" ];
+  config = lib.mkIf cfg.enable (lib.mkMerge [
+    {
+      boot.vesa = false;
 
-  # Don't allow emergency mode, because we don't have a console.
-  systemd.enableEmergencyMode = false;
+      # Since we can't manually respond to a panic, just reboot.
+      boot.kernelParams = [ "panic=1" "boot.panic_on_fail" ];
 
-  # Being headless, we don't need a GRUB splash image.
-  boot.loader.grub.splashImage = null;
+      # Don't allow emergency mode, because we don't have a console.
+      systemd.enableEmergencyMode = false;
+
+      # Being headless, we don't need a GRUB splash image.
+      boot.loader.grub.splashImage = null;
+    }
+
+    (lib.mkIf (!cfg.serial.enable) {
+      systemd.services."serial-getty@ttyS0".enable = false;
+      systemd.services."serial-getty@hvc0".enable = false;
+      systemd.services."getty@tty1".enable = false;
+      systemd.services."autovt@".enable = false;
+    })
+  ]);
 }
diff --git a/nixos/modules/profiles/headless.nix b/nixos/modules/profiles/headless.nix
index 0c5000e78a16..70173e7a4067 100644
--- a/nixos/modules/profiles/headless.nix
+++ b/nixos/modules/profiles/headless.nix
@@ -1,5 +1,5 @@
 { ... }:
 
 {
-  imports = [ ./headless-config.nix ];
+  config.profiles.headless.enable = true;
 }
