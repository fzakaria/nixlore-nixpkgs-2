From: "Joshua Giacone" <71910145+jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Updated, currently fixes libxcb and icon on waybar, not working on xmobar
Date: Tue, 22 Nov 2022 23:32:49 +0000
Message-ID: <202449.patch.743dcaa02363@nixpkgs.nixlore.dev>
In-Reply-To: <202449@nixpkgs.nixlore.dev>
References: <202449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202449/commits/743dcaa0236308ed5e3e8879e09dd0d06e9ffe3d
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/polychromatic/default.nix            | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index fc6b6a1e2d4a..9dc38b395ba4 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -1,4 +1,4 @@
-{ lib
+ lib
 , fetchFromGitHub
 , bash
 , glib
@@ -10,8 +10,12 @@
 , sassc
 , python3Packages
 , gobject-introspection
-, gtk3
 , wrapGAppsHook
+, libappindicator-gtk3
+, libxcb
+, qt5
+, ibus
+, usbutils
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -28,11 +32,9 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = ''
     patchShebangs scripts
-
     substituteInPlace scripts/build-styles.sh \
       --replace '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
       --replace '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
-
     substituteInPlace pylib/common.py \
       --replace "/usr/share/polychromatic" "$out/share/polychromatic"
   '';
@@ -41,32 +43,39 @@ python3Packages.buildPythonApplication rec {
     scripts/build-styles.sh
   '';
 
-  nativeBuildInputs = with python3Packages; [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    sassc
-    wrapGAppsHook
-  ];
-
   propagatedBuildInputs = with python3Packages; [
     colorama
     colour
-    gtk3
     openrazer
-    pygobject3
     pyqt5
     pyqtwebengine
     requests
     setproctitle
+    libxcb
+    openrazer-daemon
+    libappindicator-gtk3
+    ibus
+    usbutils
   ];
 
+  nativeBuildInputs = with python3Packages; [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    sassc
+    wrapGAppsHook
+    qt5.wrapQtAppsHook
+  ];
+
+
+
   dontWrapGapps = true;
   dontWrapQtApps = true;
 
   makeWrapperArgs = [
     "\${gappsWrapperArgs[@]}"
+    "\${qtWrapperArgs[@]}"
   ];
 
   meta = with lib; {
