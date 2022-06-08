From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] bump to 0.7.0
Date: Wed, 08 Jun 2022 17:52:04 +0000
Message-ID: <176932.patch.e172191eff55@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/e172191eff55e3b0021a5ddc7fa0836c8ff78843
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* rebase on master (python3.7 -> python3.9)
* ensure expression compiles at a minimum
---
 .../misc/polychromatic/default.nix            | 63 +++++++++----------
 pkgs/top-level/all-packages.nix               |  6 +-
 2 files changed, 33 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index 97b531c6db4e..b726174aad63 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -1,62 +1,68 @@
-{ stdenv
+{ lib
 , fetchFromGitHub
 , bash
 , cairo
 , glib
-, gnome3
-, gobject-introspection
-, gstreamer
-, gtk3
-, libcanberra-gtk3
 , pkgconfig
-, wrapGAppsHook
-, setproctitle
-, distro
-, pygobject3
+, qt5
 , buildPythonApplication
-, openrazer
-, openrazer-daemon
-, requests
 , hicolor-icon-theme
 , gdk-pixbuf
 , imagemagick
 , desktop-file-utils
 , ninja
-, webkitgtk
 , meson
 , sass
 , sassc
 , ibus
 , usbutils
+, xorg
+, pythonPackages
+, gobject-introspection
+, gtk3
+, wrapGAppsHook
 }:
 
   buildPythonApplication rec {
     name = "polychromatic-${version}";
-    version = "unstable-2020-03-10";
+    version = "0.7.0";
 
     format = "other";
 
     src = fetchFromGitHub {
       owner = "polychromatic";
       repo = "polychromatic";
-      rev = "5ca66b65c6d739e20c973b76a74054476e9c8cce";
-      sha256 = "1xvdpf7h148jgf0q7bh6fhzgvwxdfx2kav7w3kj1x9sxpkza72a1";
+      rev = "v${version}";
+      sha256 = "0sb0h90v9k0z5321zprdxqh5mmvx39avapj7m09xxlq3qacc17qh";
     };
 
-    pathsToLink = [ "/bin" "/etc" "/lib" "/share" ];
+    postPatch = ''
+      patchShebangs scripts
+    '';
+
 
     buildInputs = [
       cairo
       hicolor-icon-theme
     ];
 
-    propagatedBuildInputs = [
+    pythonPath = with pythonPackages; [
+      openrazer
+      pyqt5
+      pyqtwebengine
+    ];
+
+    propagatedBuildInputs = with pythonPackages; [
+      xorg.libxcb
+      colour
+      colorama
       setproctitle
       openrazer
       openrazer-daemon
       requests
       ibus
       usbutils
+      pyqt5
     ];
 
     nativePropagatedBuildInputs = [
@@ -66,29 +72,18 @@
       imagemagick
     ];
 
-    nativeBuildInputs = [
+    nativeBuildInputs = with pythonPackages; [
+      pyqt5
       desktop-file-utils
-      gobject-introspection
+      qt5.wrapQtAppsHook
       wrapGAppsHook
-      webkitgtk
-      gnome3.librsvg
       sass
       sassc
       ninja
       meson
     ];
 
-  postInstall = ''
-    patchShebangsAuto $out/lib/python3.7/site-packages/polychromatic
-    install -Dm755 $src/polychromatic-cli $out/bin
-    for file in $(find $out/lib/python3.7/site-packages/polychromatic -type f \( -name \*.py\* \) ); do
-      substituteInPlace $file --replace /usr/share $out/share
-      substituteInPlace $file --replace /usr/bin $out/bin
-      substituteInPlace $file --replace /usr/lib $out/lib
-    done
-  '';
-
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://polychromatic.app/";
     description = "Graphical front-end and tray applet for configuring Razer peripherals on GNU/Linux.";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7f2776647f8..92a3bee54031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24729,8 +24729,10 @@ with pkgs;
 
   poly = callPackage ../data/fonts/poly { };
 
-  polychromatic = python3Packages.callPackage ../applications/misc/polychromatic {
-    meson = pkgs.meson;
+  polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic {
+    inherit (pkgs) meson wrapGAppsHook;
+    pythonPackages = python3Packages;
+    inherit (python3Packages) buildPythonApplication;
   };
 
   polytopes_db = callPackage ../data/misc/polytopes_db { };
