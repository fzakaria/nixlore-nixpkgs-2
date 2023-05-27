From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-wide: drop usage of mesaPlatforms
Date: Sat, 27 May 2023 20:16:04 +0000
Message-ID: <234491.patch.af7aa7a12a1b@nixpkgs.nixlore.dev>
In-Reply-To: <234491@nixpkgs.nixlore.dev>
References: <234491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234491/commits/af7aa7a12a1bc078d6f3b281f11d315e9b9f96fa
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gravit/default.nix    | 2 +-
 pkgs/applications/science/chemistry/avogadro/default.nix  | 2 +-
 pkgs/applications/science/chemistry/avogadro2/default.nix | 2 +-
 pkgs/development/libraries/SDL/default.nix                | 3 +--
 pkgs/development/libraries/SDL2/default.nix               | 3 +--
 pkgs/development/libraries/SDL_compat/default.nix         | 3 +--
 pkgs/development/libraries/cairo/default.nix              | 3 +--
 pkgs/development/libraries/fox/fox-1.6.nix                | 2 +-
 pkgs/development/libraries/glew/1.10.nix                  | 2 +-
 pkgs/development/libraries/glew/default.nix               | 6 +-----
 pkgs/development/libraries/libdevil/default.nix           | 2 +-
 pkgs/development/libraries/mesa/generic.nix               | 2 +-
 pkgs/development/libraries/qt-4.x/4.8/default.nix         | 2 +-
 pkgs/development/libraries/waffle/default.nix             | 2 +-
 pkgs/development/libraries/wxwidgets/wxGTK31.nix          | 2 +-
 pkgs/development/libraries/wxwidgets/wxGTK32.nix          | 2 +-
 pkgs/development/pharo/vm/build-vm-legacy.nix             | 6 ++----
 pkgs/development/pharo/wrapper/default.nix                | 8 +++-----
 pkgs/development/python-modules/moderngl/default.nix      | 3 +--
 .../python-modules/moderngl_window/default.nix            | 2 +-
 pkgs/development/python-modules/pyglet/default.nix        | 2 +-
 pkgs/development/python-modules/pyopengl/default.nix      | 2 +-
 pkgs/development/python-modules/pyqt/4.x.nix              | 2 +-
 pkgs/development/python-modules/pyqt/5.x.nix              | 2 +-
 pkgs/development/python-modules/pyqt/6.x.nix              | 2 +-
 pkgs/development/python-modules/pyqt/pyqt6-sip.nix        | 2 +-
 pkgs/development/python-modules/pyqt/sip.nix              | 2 +-
 pkgs/development/python-modules/pyqt6-charts.nix          | 2 +-
 pkgs/development/python-modules/pyqt6-webengine.nix       | 2 +-
 pkgs/development/python-modules/pyqtwebengine/default.nix | 2 +-
 pkgs/games/anki/default.nix                               | 2 +-
 pkgs/tools/graphics/piglit/default.nix                    | 2 +-
 32 files changed, 35 insertions(+), 48 deletions(-)

diff --git a/pkgs/applications/science/astronomy/gravit/default.nix b/pkgs/applications/science/astronomy/gravit/default.nix
index a957bfc988bc..2cfb52a52abd 100644
--- a/pkgs/applications/science/astronomy/gravit/default.nix
+++ b/pkgs/applications/science/astronomy/gravit/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       view in 3D and zoom in and out.
     '';
 
-    platforms = lib.platforms.mesaPlatforms;
+    platforms = lib.platforms.unix;
     hydraPlatforms = lib.platforms.linux; # darwin times out
   };
 }
diff --git a/pkgs/applications/science/chemistry/avogadro/default.nix b/pkgs/applications/science/chemistry/avogadro/default.nix
index 547123b67957..23f15f98901b 100644
--- a/pkgs/applications/science/chemistry/avogadro/default.nix
+++ b/pkgs/applications/science/chemistry/avogadro/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Molecule editor and visualizer";
     maintainers = with maintainers; [ danielbarter ];
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
index 2ff0cab1847a..7087e4e103eb 100644
--- a/pkgs/applications/science/chemistry/avogadro2/default.nix
+++ b/pkgs/applications/science/chemistry/avogadro2/default.nix
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     description = "Molecule editor and visualizer";
     maintainers = with maintainers; [ sheepforce ];
     homepage = "https://github.com/OpenChemistry/avogadroapp";
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     license = licenses.bsd3;
   };
 }
diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index e82220b2398e..a9d28ea6ec80 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv, config, fetchurl, fetchpatch, pkg-config, audiofile, libcap, libiconv
-, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, openglSupport ? libGLSupported, libGL, libGLU
+, openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL, libGL, libGLU
 , alsaSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid, alsa-lib
 , x11Support ? !stdenv.isCygwin && !stdenv.hostPlatform.isAndroid
 , libXext, libICE, libXrandr
diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 8160554a0609..73b48d17165d 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -3,8 +3,7 @@
 , config
 , fetchurl
 , pkg-config
-, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, openglSupport ? libGLSupported
+, openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL
 , libGL
 , alsaSupport ? stdenv.isLinux && !stdenv.hostPlatform.isAndroid
 , alsa-lib
diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
index ff5d2649aa0a..1eba2b276bb9 100644
--- a/pkgs/development/libraries/SDL_compat/default.nix
+++ b/pkgs/development/libraries/SDL_compat/default.nix
@@ -7,8 +7,7 @@
 , libiconv
 , Cocoa
 , autoSignDarwinBinariesHook
-, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, openglSupport ? libGLSupported
+, openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL
 , libGL
 , libGLU
 }:
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index 70a59bfa0db7..e10a7192dc31 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -3,8 +3,7 @@
 , x11Support? !stdenv.isDarwin, libXext, libXrender
 , gobjectSupport ? true, glib
 , xcbSupport ? x11Support, libxcb, xcbutil # no longer experimental since 1.12
-, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
-, glSupport ? x11Support && config.cairo.gl or (libGLSupported && stdenv.isLinux)
+, glSupport ? x11Support && config.cairo.gl or (lib.meta.availableOn stdenv.hostPlatform libGL && !stdenv.isDarwin)
 , libGL # libGLU libGL is no longer a big dependency
 , pdfSupport ? true
 , darwin
diff --git a/pkgs/development/libraries/fox/fox-1.6.nix b/pkgs/development/libraries/fox/fox-1.6.nix
index b5b86cbe48a0..eaa5248ce42d 100644
--- a/pkgs/development/libraries/fox/fox-1.6.nix
+++ b/pkgs/development/libraries/fox/fox-1.6.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "http://fox-toolkit.org";
     license = lib.licenses.lgpl3;
     maintainers = [];
-    platforms = lib.platforms.mesaPlatforms;
+    platforms = libGLU.meta.platforms;
   };
 }
diff --git a/pkgs/development/libraries/glew/1.10.nix b/pkgs/development/libraries/glew/1.10.nix
index 3f355deb33b9..6bc85da8e41e 100644
--- a/pkgs/development/libraries/glew/1.10.nix
+++ b/pkgs/development/libraries/glew/1.10.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.free; # different files under different licenses
       #["BSD" "GLX" "SGI-B" "GPL2"]
     pkgConfigModules = [ "glew" ];
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
   };
 })
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 5e1c986be28f..226d7237cd3d 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -57,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://glew.sourceforge.net/";
     license = with licenses; [ /* modified bsd */ free mit gpl2Only ]; # For full details, see https://github.com/nigels-com/glew#copyright-and-licensing
     pkgConfigModules = [ "glew" ];
-    platforms = with platforms;
-      if enableEGL then
-        subtractLists darwin mesaPlatforms
-      else
-        mesaPlatforms;
+    platforms = platforms.all;
   };
 })
diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index 0cba50c3a924..1ce3a9d5a7bc 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "An image library which can can load, save, convert, manipulate, filter and display a wide variety of image formats";
     license = licenses.lgpl2;
     pkgConfigModules = [ "IL" ];
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ ];
   };
 })
diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
index ea7c1cb8b7b5..776aef16e207 100644
--- a/pkgs/development/libraries/mesa/generic.nix
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -369,7 +369,7 @@ self = stdenv.mkDerivation {
     homepage = "https://www.mesa3d.org/";
     changelog = "https://www.mesa3d.org/relnotes/${version}.html";
     license = licenses.mit; # X11 variant, in most files
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ primeos vcunat ]; # Help is welcome :)
   };
 };
diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index 68a300ac250d..95cef16dc038 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -4,7 +4,7 @@
 , libmng, which, libGLU, openssl, dbus, cups, pkg-config
 , libtiff, glib, icu, libmysqlclient, postgresql, sqlite, perl, coreutils, libXi
 , alsa-lib
-, libGLSupported ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
+, libGLSupported ? lib.meta.availableOn stdenv.hostPlatform libGLU
 , gtkStyle ? stdenv.hostPlatform == stdenv.buildPlatform, gtk2, gdk-pixbuf
 , gnomeStyle ? false, libgnomeui, GConf, gnome_vfs
 , developerBuild ? false
diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
index e2a90d2e284d..1d5b72d3c2be 100644
--- a/pkgs/development/libraries/waffle/default.nix
+++ b/pkgs/development/libraries/waffle/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     description = "A cross-platform C library that allows one to defer selection of an OpenGL API and window system until runtime";
     homepage = "https://www.waffle-gl.org/";
     license = licenses.bsd2;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ Flakebi ];
   };
 }
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
index 7295c65d68b9..22f8bf4b2d25 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK31.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
@@ -17,7 +17,7 @@
 , compat30 ? true
 , unicode ? true
 , withEGL ? true
-, withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
+, withMesa ? lib.meta.availableOn stdenv.hostPlatform libGLU
 , withWebKit ? stdenv.isDarwin
 , webkitgtk
 , setfile
diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
index 8dbc6f87061d..3ae0ff3bbcc3 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
@@ -23,7 +23,7 @@
 , compat28 ? false
 , compat30 ? true
 , unicode ? true
-, withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
+, withMesa ? lib.meta.availableOn stdenv.hostPlatform libGLU
 , withWebKit ? stdenv.isDarwin
 , webkitgtk
 , setfile
diff --git a/pkgs/development/pharo/vm/build-vm-legacy.nix b/pkgs/development/pharo/vm/build-vm-legacy.nix
index 12de7e84dbcd..80b37c2c0f84 100644
--- a/pkgs/development/pharo/vm/build-vm-legacy.nix
+++ b/pkgs/development/pharo/vm/build-vm-legacy.nix
@@ -95,10 +95,8 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     maintainers = [ maintainers.lukego ];
+    platforms = platforms.unix;
     # Pharo VM sources are packaged separately for darwin (OS X)
-    platforms = lib.filter
-      (system: with lib.systems.elaborate { inherit system; };
-         isUnix && !isDarwin)
-      lib.platforms.mesaPlatforms;
+    badPlatforms = platforms.darwin;
   };
 }
diff --git a/pkgs/development/pharo/wrapper/default.nix b/pkgs/development/pharo/wrapper/default.nix
index 1202b2dce6d4..e4baad915c06 100644
--- a/pkgs/development/pharo/wrapper/default.nix
+++ b/pkgs/development/pharo/wrapper/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, file, makeDesktopItem, cog32, spur32, spur64 ? "none" }:
+{ lib, stdenv, file, makeDesktopItem, cog32, spur32, spur64 ? "none", libGLU }:
 
 stdenv.mkDerivation rec {
   name = "pharo";
@@ -50,11 +50,9 @@ stdenv.mkDerivation rec {
     homepage = "http://pharo.org";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.lukego ];
+    platforms = lib.platforms.unix;
     # Pharo VM sources are packaged separately for darwin (OS X)
-    platforms = lib.filter
-      (system: with lib.systems.elaborate { inherit system; };
-         isUnix && !isDarwin)
-      lib.platforms.mesaPlatforms;
+    badPlatforms = lib.platforms.darwin;
   };
 }
 
diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
index 60a1374d9ae8..b3c4d930f88d 100644
--- a/pkgs/development/python-modules/moderngl/default.nix
+++ b/pkgs/development/python-modules/moderngl/default.nix
@@ -41,7 +41,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/moderngl/moderngl/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ c0deaddict ];
-    # should be mesaPlatforms, darwin build breaks.
-    platforms = platforms.linux;
+    platforms = libGL.meta.platforms;
   };
 }
diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
index 36294fab76fe..c49961cdbd82 100644
--- a/pkgs/development/python-modules/moderngl_window/default.nix
+++ b/pkgs/development/python-modules/moderngl_window/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/moderngl/moderngl_window";
     description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
     license = licenses.mit;
-    platforms = platforms.linux; # should be mesaPlatforms, darwin build breaks.
+    platforms = moderngl.meta.platforms;
     maintainers = with maintainers; [ c0deaddict ];
   };
 }
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 29d3bab48ab1..be599ecfbfbd 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -106,6 +106,6 @@ buildPythonPackage rec {
     homepage = "http://www.pyglet.org/";
     description = "A cross-platform windowing and multimedia library";
     license = licenses.bsd3;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index 66f2bada16e2..54b5abdd96d7 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
       liberal BSD-style Open-Source license.
     '';
     license = "BSD-style";
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
   };
 
 
diff --git a/pkgs/development/python-modules/pyqt/4.x.nix b/pkgs/development/python-modules/pyqt/4.x.nix
index a0bf3f03f600..bab2f005fd86 100644
--- a/pkgs/development/python-modules/pyqt/4.x.nix
+++ b/pkgs/development/python-modules/pyqt/4.x.nix
@@ -64,6 +64,6 @@ buildPythonPackage rec {
     license = "GPL";
     homepage = "http://www.riverbankcomputing.co.uk";
     maintainers = [ maintainers.sander ];
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index f43038fac296..f16c4d9116c0 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -136,7 +136,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt5";
     homepage    = "https://riverbankcomputing.com/";
     license     = licenses.gpl3Only;
-    platforms   = platforms.mesaPlatforms;
+    platforms   = platforms.all;
     maintainers = with maintainers; [ sander ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index d24d3f362eb3..c39c1fdc5957 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -139,7 +139,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt6";
     homepage = "https://riverbankcomputing.com/";
     license = licenses.gpl3Only;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ LunNova ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
index e03db542afe7..826999091e14 100644
--- a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
+++ b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt5";
     homepage = "https://www.riverbankcomputing.com/software/sip/";
     license = licenses.gpl3Only;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ LunNova ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
index ea8a518afd0d..1c310f2d6a9e 100644
--- a/pkgs/development/python-modules/pyqt/sip.nix
+++ b/pkgs/development/python-modules/pyqt/sip.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt5";
     homepage    = "https://www.riverbankcomputing.com/software/sip/";
     license     = licenses.gpl3Only;
-    platforms   = platforms.mesaPlatforms;
+    platforms   = platforms.all;
     maintainers = with maintainers; [ sander ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt6-charts.nix b/pkgs/development/python-modules/pyqt6-charts.nix
index 6d2a110c8890..99b43d068590 100644
--- a/pkgs/development/python-modules/pyqt6-charts.nix
+++ b/pkgs/development/python-modules/pyqt6-charts.nix
@@ -71,7 +71,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt6 QtCharts";
     homepage = "https://riverbankcomputing.com/";
     license = licenses.gpl3Only;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ dandellion ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt6-webengine.nix b/pkgs/development/python-modules/pyqt6-webengine.nix
index d3b70a02f77d..c55cf7924d0e 100644
--- a/pkgs/development/python-modules/pyqt6-webengine.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine.nix
@@ -83,7 +83,7 @@ buildPythonPackage rec {
     description = "Python bindings for Qt6 WebEngine";
     homepage = "https://riverbankcomputing.com/";
     license = licenses.gpl3Only;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ LunNova nrdxp ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 7ad39633b7e5..0681a1858652 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -71,6 +71,6 @@ in buildPythonPackage rec {
     description = "Python bindings for Qt5";
     homepage    = "http://www.riverbankcomputing.co.uk";
     license     = licenses.gpl3;
-    platforms   = lib.lists.intersectLists qtwebengine.meta.platforms platforms.mesaPlatforms;
+    platforms   = qtwebengine.meta.platforms;
   };
 }
diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 9b3c3367d3d2..3e479105f14e 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -276,7 +276,7 @@ python3.pkgs.buildPythonApplication {
       or even practicing guitar chords!
     '';
     license = licenses.agpl3Plus;
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ oxij Profpatsch euank ];
   };
 }
diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
index 561268b3f4b3..f468118242a2 100644
--- a/pkgs/tools/graphics/piglit/default.nix
+++ b/pkgs/tools/graphics/piglit/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     description = "An OpenGL test suite, and test-suite runner";
     homepage = "https://gitlab.freedesktop.org/mesa/piglit";
     license = licenses.free; # custom license. See COPYING in the source repo.
-    platforms = platforms.mesaPlatforms;
+    platforms = platforms.all;
     maintainers = with maintainers; [ Flakebi ];
   };
 }
