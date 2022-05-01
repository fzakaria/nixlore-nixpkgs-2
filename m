From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma5: add environment.plasma5.excludePackages option
Date: Sun, 01 May 2022 16:53:37 +0000
Message-ID: <171156.patch.2d85cdb7697d@nixpkgs.nixlore.dev>
In-Reply-To: <171156@nixpkgs.nixlore.dev>
References: <171156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171156/commits/2d85cdb7697d696a450352425be748f13064833a
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/plasma5.nix | 26 ++++++++++++++-----
 nixos/tests/plasma5.nix                       |  9 ++++---
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 3ca044ad5bc8..9488d124007a 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 let
   xcfg = config.services.xserver;
@@ -32,7 +32,8 @@ let
   inherit (lib)
     getBin optionalString
     mkRemovedOptionModule mkRenamedOptionModule
-    mkDefault mkIf mkMerge mkOption types;
+    mkDefault mkIf mkMerge mkOption types literalExpression
+    ;
 
   ini = pkgs.formats.ini { };
 
@@ -222,13 +223,24 @@ in
         is not strictly required for Plasma Mobile to run.
       '';
     };
+
+  };
+  options.environment.plasma5.excludePackages = mkOption {
+    default = [ ];
+    example =
+      literalExpression "[ pkgs.plasma5Packages.elisa ]";
+    type = types.listOf types.package;
+    description =
+      "Packages that should be excluded from the default Plasma installation.";
   };
 
+
   imports = [
     (mkRemovedOptionModule [ "services" "xserver" "desktopManager" "plasma5" "enableQt4Support" ] "Phonon no longer supports Qt 4.")
     (mkRenamedOptionModule [ "services" "xserver" "desktopManager" "kde5" ] [ "services" "xserver" "desktopManager" "plasma5" ])
   ];
 
+
   config = mkMerge [
     # Common Plasma dependencies
     (mkIf (cfg.enable || cfg.mobile.enable) {
@@ -457,7 +469,7 @@ in
       environment.systemPackages =
         with libsForQt5;
         with plasma5; with kdeGear; with kdeFrameworks;
-        [
+        utils.removePackagesByName [
           ksystemstats
           kinfocenter
           kmenuedit
@@ -476,7 +488,7 @@ in
           elisa
           gwenview
           okular
-        ]
+        ] config.environment.plasma5.excludePackages
       ;
 
       systemd.user.services = {
@@ -515,8 +527,9 @@ in
       ];
 
       environment.systemPackages =
-        with libsForQt5;
+        with libsForQt5; with libsForQt5.plasmaMobileGear;
         with plasma5; with kdeApplications; with kdeFrameworks;
+        utils.removePackagesByName (
         [
           # Basic packages without which Plasma Mobile fails to work properly.
           plasma-mobile
@@ -524,7 +537,7 @@ in
           pkgs.maliit-framework
           pkgs.maliit-keyboard
         ]
-        ++ lib.optionals (cfg.mobile.installRecommendedSoftware) (with libsForQt5.plasmaMobileGear;[
+        ++ lib.optionals (cfg.mobile.installRecommendedSoftware) [
           # Additional software made for Plasma Mobile.
           alligator
           angelfish
@@ -543,6 +556,7 @@ in
           plasma-settings
           spacebar
         ])
+          config.environment.plasma5.excludePackages
       ;
 
       # The following services are needed or the UI is broken.
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index 3358a72570e8..ed5eb515ca71 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -6,9 +6,7 @@ import ./make-test-python.nix ({ pkgs, ...} :
     maintainers = [ ttuegel ];
   };
 
-  nodes.machine = { ... }:
-
-  {
+  nodes.machine = { ... }: {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
     services.xserver.displayManager.sddm.enable = true;
@@ -19,6 +17,8 @@ import ./make-test-python.nix ({ pkgs, ...} :
       user = "alice";
     };
     hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
+    environment.plasma5.excludePackages =
+      [ pkgs.libsForQt5.kdeGear.elisa ];
   };
 
   testScript = { nodes, ... }: let
@@ -52,6 +52,9 @@ import ./make-test-python.nix ({ pkgs, ...} :
         machine.execute("su - ${user.name} -c 'DISPLAY=:0.0 systemsettings5 >&2 &'")
         machine.wait_for_window("Settings")
 
+    with subtest("Should not have excluded packages"):
+        machine.fail("su - ${user.name} -c 'DISPLAY=:0.0 elisa >&2'")
+
     with subtest("Wait to get a screenshot"):
         machine.execute(
             "${xdo} key Alt+F1 sleep 10"
