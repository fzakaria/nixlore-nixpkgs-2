From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita: 1.0.0-alpha.2 -> 1.0.0.alpha.3
Date: Thu, 14 Oct 2021 15:50:34 +0000
Message-ID: <141299.c943487879@nixpkgs.nixlore.dev>
In-Reply-To: <141299@nixpkgs.nixlore.dev>
References: <141299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141299#issuecomment-943487879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for the tests:
```patch
From adb8f80b50f0ab5b5f7cf4e194d1e50f54fc8e4b Mon Sep 17 00:00:00 2001
From: Jan Tojnar <jtojnar@gmail.com>
Date: Thu, 14 Oct 2021 17:48:30 +0200
Subject: [PATCH] fixup! libadwaita: 1.0.0-alpha.2 -> 1.0.0.alpha.3

---
 .../libraries/libadwaita/default.nix          | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 8470835cc1a..8e46c0309db 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -12,10 +12,10 @@
 , vala
 , gobject-introspection
 , fribidi
+, glib
 , gtk4
-, dbus
 , gnome
-, xdg-desktop-portal
+, gsettings-desktop-schemas
 , xvfb-run
 }:
 
@@ -53,24 +53,34 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fribidi
     gobject-introspection
+    glib
     gtk4
   ];
 
   checkInputs = [
-    dbus
     gnome.adwaita-icon-theme
-    xdg-desktop-portal
     xvfb-run
   ];
 
-  doCheck = false; # FIXME
+  doCheck = true;
 
   checkPhase = ''
     runHook preCheck
 
-    HOME=$TEMPDIR xvfb-run \
-      dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test
+    testEnvironment=(
+      # Disable portal since we cannot run it in tests.
+      ADW_DISABLE_PORTAL=1
+
+      # AdwSettings needs to be initialized from “org.gnome.desktop.interface” GSettings schema when portal is not used for color scheme.
+      # It will not actually be used since the “color-scheme” key will only have been introduced in GNOME 42, falling back to detecting theme name.
+      # See adw_settings_constructed function in https://gitlab.gnome.org/GNOME/libadwaita/commit/60ec69f0a5d49cad8a6d79e4ecefd06dc6e3db12
+      "XDG_DATA_DIRS=${glib.getSchemaPath gsettings-desktop-schemas}/../.."
+
+      # Tests need a cache directory
+      "HOME=$TMPDIR"
+    )
+    env "''${testEnvironment[@]}" xvfb-run \
+      meson test --print-errorlogs
 
     runHook postCheck
   '';
-- 
2.33.0
```
