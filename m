From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] deepin.dde-kwin: 5.0.0 -> 5.1.0.4
Date: Tue, 07 Jul 2020 19:36:04 +0000
Message-ID: <92625.patch.1418845173f5@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/1418845173f5f22e190231430142f57d793ad7e0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-kwin/default.nix | 34 +++++++++++------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-kwin/default.nix b/pkgs/desktops/deepin/dde-kwin/default.nix
index ce1a1a8dda03..5fd8a4e2cfe8 100644
--- a/pkgs/desktops/deepin/dde-kwin/default.nix
+++ b/pkgs/desktops/deepin/dde-kwin/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , mkDerivation
-, pkgconfig
+, pkg-config
 , fetchFromGitHub
 , deepin
 , cmake
@@ -11,10 +11,11 @@
 , kwindowsystem
 , kcoreaddons
 , kwin
-, dtkcore
+, dtkgui
 , gsettings-qt
 , fontconfig
 , deepin-desktop-schemas
+, deepin-wallpapers
 , glib
 , libXrender
 , mtdev
@@ -26,19 +27,18 @@
 , epoxy
 , qt5integration
 , dde-session-ui
-, dbus
 , wrapGAppsHook
 }:
 
 mkDerivation rec {
   pname = "dde-kwin";
-  version = "5.0.0";
+  version = "5.1.0.4";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0bvkx9h5ygj46a0j76kfyq3gvk6zn4fx6clhrmcr40hbi2k33cbl";
+    sha256 = "0jxa2r3ksgcfkwqwks3ylc61cip8659raq3bjn4p6prvnixww9ql";
   };
 
   nativeBuildInputs = [
@@ -46,13 +46,14 @@ mkDerivation rec {
     deepin-gettext-tools
     deepin.setupHook
     extra-cmake-modules
-    pkgconfig
+    pkg-config
     wrapGAppsHook
   ];
 
   buildInputs = [
     deepin-desktop-schemas
-    dtkcore
+    deepin-wallpapers
+    dtkgui
     epoxy
     fontconfig
     glib
@@ -97,19 +98,14 @@ mkDerivation rec {
 
     fixPath ${deepin-gettext-tools} /usr/bin/deepin-desktop-ts-convert translate_desktop2ts.sh translate_ts2desktop.sh
 
-    fixPath $out /etc/xdg configures/CMakeLists.txt deepin-wm-dbus/deepinwmfaker.cpp
-
-    # TODO: Need environmental patch
-    fixPath /run/current-system/sw /usr/lib plugins/kwin-xcb/plugin/main.cpp
-
-    substituteInPlace configures/kwin-wm-multitaskingview.desktop \
-      --replace "dbus-send" "${dbus}/bin/dbus-send"
+    fixPath $out /etc/xdg configures/CMakeLists.txt configures/kwin_no_scale.in deepin-wm-dbus/deepinwmfaker.cpp
 
     fixPath ${dde-session-ui} /usr/lib/deepin-daemon/dde-warning-dialog deepin-wm-dbus/deepinwmfaker.cpp
 
-    # Correct qt plugin installation path to be within dde-kwin prefix.
-    substituteInPlace CMakeLists.txt \
-      --subst-var-by plugin_path "$out/$qtPluginPrefix"
+    substituteInPlace plugins/kwineffects/multitasking/background.cpp --replace "/usr/share/backgrounds/default_background.jpg" "${deepin-wallpapers}/share/backgrounds/deepin/desktop.jpg"
+
+    # Correct qt plugin installation path to be within dde-kwin prefix
+    substituteInPlace CMakeLists.txt --subst-var-by plugin_path "$out/$qtPluginPrefix"
   '';
 
   postInstall = ''
@@ -128,7 +124,9 @@ mkDerivation rec {
     )
   '';
 
-  enableParallelBuilding = true;
+  postFixup = ''
+    searchHardCodedPaths $out  # debugging
+  '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
