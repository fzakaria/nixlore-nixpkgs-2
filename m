From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/36] requested changes
Date: Sun, 24 May 2020 10:51:56 +0000
Message-ID: <88767.patch.591f58619786@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/591f58619786513ba7119ff158370e3c0adda849
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/phosh-ui.nix           | 61 +++++++++++++++++++
 .../window-managers/phosh/default.nix         |  5 +-
 3 files changed, 64 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/programs/phosh-ui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 89677970dd9a..e8d9dc8c27b1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -141,6 +141,7 @@
   ./programs/npm.nix
   ./programs/oblogout.nix
   ./programs/plotinus.nix
+  ./programs/phosh-ui.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
   ./programs/sedutil.nix
diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
new file mode 100644
index 000000000000..824214965431
--- /dev/null
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -0,0 +1,61 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkOption mkIf types;
+  cfg = config.programs.phosh-ui;
+
+  oskItem = pkgs.makeDesktopItem {
+    name = "sm.puri.OSK0";
+    type = "Application";
+    desktopName = "On-screen keyboard";
+    exec = "${pkgs.squeekboard}/bin/squeekboard";
+    categories = "GNOME;Core;";
+    extraEntries = ''
+      OnlyShowIn=GNOME;
+      NoDisplay=true
+      X-GNOME-Autostart-Phase=Panel
+      X-GNOME-Provides=inputmethod
+      X-GNOME-Autostart-Notify=true
+      X-GNOME-AutoRestart=true
+    '';
+  };
+in
+
+{
+  ###### interface
+
+  options = {
+    programs.phosh-ui = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Phosh, related packages and default configurations.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    # https://source.puri.sm/Librem5/phosh/-/issues/303
+    security.pam.services.phosh = {
+      text = ''
+        #
+        # /etc/pam.d/phosh - Phosh login
+        #
+        auth    requisite       pam_nologin.so
+        auth    required        pam_succeed_if.so user != root quiet_success
+        auth    required        pam_securetty.so
+        auth    requisite       pam_nologin.so
+        auth    optional        ${pkgs.gnome3.gnome_keyring}/lib/security/pam_gnome_keyring.so
+      '';
+    };
+
+    security.pam.services.gdm.enableGnomeKeyring = true;
+
+    environment.systemPackages = [ pkgs.phoc pkgs.phosh pkgs.squeekboard oskItem ];
+  };
+
+}
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 95d75144827f..1e8a70ec68da 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -75,9 +75,6 @@ in stdenv.mkDerivation rec {
     gnome3.gnome-control-center
     gnome3.gnome-desktop
     gnome3.gnome-session
-    # https://gitlab.alpinelinux.org/alpine/aports/-/issues/11502
-    gnome3.gnome-shell
-    gnome3.mutter
     gtk3
     pam
     upower
@@ -113,6 +110,8 @@ in stdenv.mkDerivation rec {
   postFixup = ''
     mkdir -p $out/share/wayland-sessions
     ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions/
+    # The OSK0.desktop points to a dummy stub that's not needed
+    rm $out/share/applications/sm.puri.OSK0.desktop
   '';
 
   passthru = {
