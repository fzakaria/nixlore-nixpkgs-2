From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pantheon.switchboard-plug-keyboard: 8.1.1 -> 9.0.0
Date: Sun, 13 Dec 2026 09:23:56 +0000
Message-ID: <601757.patch.052236080061@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/052236080061c66c3ed4702ee891099964136114
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/settings-keyboard/compare/8.1.1...9.0.0
---
 .../switchboard-plugs/keyboard/default.nix    | 27 ++++++++++---------
 .../hide-onscreen-keyboard-settings.patch     | 12 ---------
 2 files changed, 15 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/hide-onscreen-keyboard-settings.patch

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
index bba2e61ca64c..b43ed9478410 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/default.nix
@@ -8,9 +8,11 @@
   ninja,
   pkg-config,
   vala,
+  elementary-dock,
   elementary-settings-daemon,
   libadwaita,
   libgee,
+  gala,
   gettext,
   gnome-settings-daemon,
   granite7,
@@ -18,20 +20,22 @@
   gtk4,
   libxml2,
   libgnomekbd,
-  libxklavier,
   ibus,
+  mutter,
   switchboard,
+  wingpanel-indicator-sound,
+  xkeyboard-config,
 }:
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-keyboard";
-  version = "8.1.1";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "settings-keyboard";
     rev = version;
-    hash = "sha256-JuFx0PkbB6ctXhqtORlgtSq9oigaLL2N4IKX7NQgHcU=";
+    hash = "sha256-IzMbEXaoQAKybvDUniPOh/Dk3gkT/0UFVYdoUbdRSvs=";
   };
 
   patches = [
@@ -39,11 +43,6 @@ stdenv.mkDerivation rec {
     # https://github.com/elementary/settings-keyboard/issues/324
     ./hide-install-unlisted-engines-button.patch
 
-    # We no longer ship Pantheon X11 session in NixOS.
-    # https://github.com/elementary/session-settings/issues/91
-    # https://github.com/elementary/session-settings/issues/82
-    ./hide-onscreen-keyboard-settings.patch
-
     (replaceVars ./fix-paths.patch {
       inherit libgnomekbd;
     })
@@ -51,7 +50,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     gettext # msgfmt
-    libxml2
     meson
     ninja
     pkg-config
@@ -59,16 +57,21 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    elementary-dock # io.elementary.dock.keybindings
     elementary-settings-daemon # io.elementary.settings-daemon.applications
-    gnome-settings-daemon # media-keys
+    gala # io.elementary.desktop.wm.keybindings
+    gnome-settings-daemon # org.gnome.settings-daemon.plugins.media-keys
     granite7
     gsettings-desktop-schemas
     gtk4
-    ibus
+    ibus # org.freedesktop.ibus.panel.emoji
     libadwaita
     libgee
-    libxklavier
+    libxml2
+    mutter # org.gnome.mutter.keybindings
     switchboard
+    wingpanel-indicator-sound # io.elementary.desktop.wingpanel.sound
+    xkeyboard-config
   ];
 
   passthru = {
diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/hide-onscreen-keyboard-settings.patch b/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/hide-onscreen-keyboard-settings.patch
deleted file mode 100644
index 4b64f4b93c29..000000000000
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/keyboard/hide-onscreen-keyboard-settings.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/Behavior/Behavior.vala b/src/Behavior/Behavior.vala
-index a1929fe4..2f332694 100644
---- a/src/Behavior/Behavior.vala
-+++ b/src/Behavior/Behavior.vala
-@@ -227,7 +227,6 @@ public class Keyboard.Behaviour.Page : Gtk.Box {
-         blink_grid.attach (scale_blink_time, 1, 2);
- 
-         var box = new Gtk.Box (VERTICAL, 18);
--        box.append (onscreen_keyboard_grid);
-         box.append (blink_grid);
-         box.append (repeat_grid);
-         box.append (stickykeys_grid);
