From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] cairomm: rename to cairomm_1_0, alias
Date: Mon, 06 Sep 2021 12:43:41 +0000
Message-ID: <136893.patch.038643926554@nixpkgs.nixlore.dev>
In-Reply-To: <136893@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893/commits/03864392655471d11f98329946c038dfca3b7c1f
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/5.nix          |  4 +-
 pkgs/applications/audio/ardour/default.nix    |  4 +-
 pkgs/applications/audio/artyFX/default.nix    |  4 +-
 .../audio/infamousPlugins/default.nix         |  4 +-
 pkgs/applications/audio/sorcer/default.nix    |  4 +-
 pkgs/applications/graphics/k3d/default.nix    |  4 +-
 .../misc/gImageReader/default.nix             |  4 +-
 pkgs/applications/misc/workrave/default.nix   |  4 +-
 pkgs/development/libraries/cairomm/1.0.nix    | 45 +++++++++++++++++++
 .../development/libraries/cairomm/default.nix | 45 -------------------
 pkgs/development/libraries/gtkmm/2.x.nix      |  4 +-
 pkgs/development/libraries/gtkmm/3.x.nix      |  4 +-
 .../development/libraries/pangomm/default.nix |  4 +-
 .../python-modules/graph-tool/2.x.x.nix       |  4 +-
 pkgs/top-level/all-packages.nix               |  4 +-
 15 files changed, 71 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/development/libraries/cairomm/1.0.nix
 delete mode 100644 pkgs/development/libraries/cairomm/default.nix

diff --git a/pkgs/applications/audio/ardour/5.nix b/pkgs/applications/audio/ardour/5.nix
index a67118afe15d..fd6dba500d4e 100644
--- a/pkgs/applications/audio/ardour/5.nix
+++ b/pkgs/applications/audio/ardour/5.nix
@@ -3,7 +3,7 @@
 , alsa-lib
 , aubio
 , boost
-, cairomm
+, cairomm_1_0
 , curl
 , doxygen
 , fftwSinglePrec
@@ -77,7 +77,7 @@ in stdenv.mkDerivation rec {
     alsa-lib
     aubio
     boost
-    cairomm
+    cairomm_1_0
     curl
     dbus
     fftw
diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index af53673f4c95..e8f375cbe142 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -3,7 +3,7 @@
 , alsa-lib
 , aubio
 , boost
-, cairomm
+, cairomm_1_0
 , cppunit
 , curl
 , dbus
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     aubio
     boost
-    cairomm
+    cairomm_1_0
     cppunit
     curl
     dbus
diff --git a/pkgs/applications/audio/artyFX/default.nix b/pkgs/applications/audio/artyFX/default.nix
index 2bf6b2a8046f..d74eb2b1a321 100644
--- a/pkgs/applications/audio/artyFX/default.nix
+++ b/pkgs/applications/audio/artyFX/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub , cairomm, cmake, libjack2, libpthreadstubs, libXdmcp, libxshmfence, libsndfile, lv2, ntk, pkg-config }:
+{ lib, stdenv, fetchFromGitHub , cairomm_1_0, cmake, libjack2, libpthreadstubs, libXdmcp, libxshmfence, libsndfile, lv2, ntk, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "artyFX";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ cairomm libjack2 libpthreadstubs libXdmcp libxshmfence libsndfile lv2 ntk ];
+  buildInputs = [ cairomm_1_0 libjack2 libpthreadstubs libXdmcp libxshmfence libsndfile lv2 ntk ];
 
   meta = with lib; {
     homepage = "http://openavproductions.com/artyfx/";
diff --git a/pkgs/applications/audio/infamousPlugins/default.nix b/pkgs/applications/audio/infamousPlugins/default.nix
index dd96f720e939..013290850b58 100644
--- a/pkgs/applications/audio/infamousPlugins/default.nix
+++ b/pkgs/applications/audio/infamousPlugins/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, pkg-config, cairomm, cmake, lv2, libpthreadstubs, libXdmcp, libXft, ntk, pcre, fftwFloat, zita-resampler }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, pkg-config, cairomm_1_0, cmake, lv2, libpthreadstubs, libXdmcp, libXft, ntk, pcre, fftwFloat, zita-resampler }:
 
 stdenv.mkDerivation rec {
   pname = "infamousPlugins";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     })
   ];
   nativeBuildInputs = [ pkg-config cmake ];
-  buildInputs = [ cairomm lv2 libpthreadstubs libXdmcp libXft ntk pcre fftwFloat zita-resampler ];
+  buildInputs = [ cairomm_1_0 lv2 libpthreadstubs libXdmcp libXft ntk pcre fftwFloat zita-resampler ];
 
   meta = with lib; {
     homepage = "https://ssj71.github.io/infamousPlugins";
diff --git a/pkgs/applications/audio/sorcer/default.nix b/pkgs/applications/audio/sorcer/default.nix
index 59c7d91a3e38..35736dc49144 100644
--- a/pkgs/applications/audio/sorcer/default.nix
+++ b/pkgs/applications/audio/sorcer/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub , boost, cairomm, cmake, libsndfile, lv2, ntk, pkg-config, python }:
+{ lib, stdenv, fetchFromGitHub , boost, cairomm_1_0, cmake, libsndfile, lv2, ntk, pkg-config, python }:
 
 stdenv.mkDerivation rec {
   pname = "sorcer";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ boost cairomm libsndfile lv2 ntk python ];
+  buildInputs = [ boost cairomm_1_0 libsndfile lv2 ntk python ];
 
   postPatch = ''
      # Fix build with lv2 1.18: https://github.com/brummer10/guitarix/commit/c0334c72
diff --git a/pkgs/applications/graphics/k3d/default.nix b/pkgs/applications/graphics/k3d/default.nix
index 965464bab48c..001c6bddca9c 100644
--- a/pkgs/applications/graphics/k3d/default.nix
+++ b/pkgs/applications/graphics/k3d/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, ftgl, glew, asciidoc
 , cmake, ninja, libGLU, libGL, zlib, python2, expat, libxml2, libsigcxx, libuuid, freetype
-, libpng, boost, doxygen, cairomm, pkg-config, libjpeg, libtiff
+, libpng, boost, doxygen, cairomm_1_0, pkg-config, libjpeg, libtiff
 , gettext, intltool, perl, gtkmm2, glibmm_2_4, gtkglext, libXmu }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
      libGLU libGL zlib python2 expat libxml2 libsigcxx libuuid freetype libpng
-     boost cairomm libjpeg libtiff
+     boost cairomm_1_0 libjpeg libtiff
      ftgl glew gtkmm2 glibmm_2_4 gtkglext libXmu
     ];
 
diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
index 2e1afa8053b9..12fc5085cf3d 100644
--- a/pkgs/applications/misc/gImageReader/default.nix
+++ b/pkgs/applications/misc/gImageReader/default.nix
@@ -7,7 +7,7 @@
 # Gtk deps
 # upstream gImagereader supports Qt too
 , gobject-introspection, wrapGAppsHook
-, gtkmm3, gtksourceview3, gtksourceviewmm, gtkspell3, gtkspellmm, cairomm
+, gtkmm3, gtksourceview3, gtksourceviewmm, gtkspell3, gtkspellmm, cairomm_1_0
 }:
 
 let
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     gtkspellmm
     gtksourceview3
     gtksourceviewmm
-    cairomm
+    cairomm_1_0
     json-glib
   ];
 
diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
index bd9ca15c1dbb..cb355aea9bb1 100644
--- a/pkgs/applications/misc/workrave/default.nix
+++ b/pkgs/applications/misc/workrave/default.nix
@@ -2,7 +2,7 @@
 , autoconf, autoconf-archive, automake, gettext, intltool, libtool, pkg-config
 , libICE, libSM, libXScrnSaver, libXtst, cheetah
 , gobject-introspection, glib, glibmm_2_4, gtkmm3, atk, pango, pangomm, cairo
-, cairomm , dbus, dbus-glib, gdome2, gstreamer, gst-plugins-base
+, cairomm_1_0 , dbus, dbus-glib, gdome2, gstreamer, gst-plugins-base
 , gst-plugins-good, libsigcxx }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libICE libSM libXScrnSaver libXtst cheetah
-    gobject-introspection glib glibmm_2_4 gtkmm3 atk pango pangomm cairo cairomm
+    gobject-introspection glib glibmm_2_4 gtkmm3 atk pango pangomm cairo cairomm_1_0
     dbus dbus-glib gdome2 gstreamer gst-plugins-base gst-plugins-good libsigcxx
   ];
 
diff --git a/pkgs/development/libraries/cairomm/1.0.nix b/pkgs/development/libraries/cairomm/1.0.nix
new file mode 100644
index 000000000000..384b1b0e7cb1
--- /dev/null
+++ b/pkgs/development/libraries/cairomm/1.0.nix
@@ -0,0 +1,45 @@
+{ fetchurl, lib, stdenv, pkg-config, darwin, cairo, fontconfig, freetype, libsigcxx, meson, ninja }:
+
+stdenv.mkDerivation rec {
+  pname = "cairomm";
+  version = "1.14.3";
+
+  src = fetchurl {
+    url = "https://www.cairographics.org/releases/${pname}-${version}.tar.xz";
+    # gnome doesn't have the latest version ATM; beware: same name but different hash
+    #url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-DTfgZ8XEyngIt87dq/4ZMsW9KnUK1k+zIeEhNTYpfng=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  propagatedBuildInputs = [ cairo libsigcxx ];
+  buildInputs = [ fontconfig freetype ]
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    ApplicationServices
+  ]);
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A 2D graphics library with support for multiple output devices";
+
+    longDescription = ''
+      Cairo is a 2D graphics library with support for multiple output
+      devices.  Currently supported output targets include the X
+      Window System, Quartz, Win32, image buffers, PostScript, PDF,
+      and SVG file output.  Experimental backends include OpenGL
+      (through glitz), XCB, BeOS, OS/2, and DirectFB.
+
+      Cairo is designed to produce consistent output on all output
+      media while taking advantage of display hardware acceleration
+      when available (e.g., through the X Render Extension).
+    '';
+
+    homepage = "https://www.cairographics.org/";
+
+    license = with licenses; [ lgpl2Plus mpl10 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/cairomm/default.nix b/pkgs/development/libraries/cairomm/default.nix
deleted file mode 100644
index 384b1b0e7cb1..000000000000
--- a/pkgs/development/libraries/cairomm/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ fetchurl, lib, stdenv, pkg-config, darwin, cairo, fontconfig, freetype, libsigcxx, meson, ninja }:
-
-stdenv.mkDerivation rec {
-  pname = "cairomm";
-  version = "1.14.3";
-
-  src = fetchurl {
-    url = "https://www.cairographics.org/releases/${pname}-${version}.tar.xz";
-    # gnome doesn't have the latest version ATM; beware: same name but different hash
-    #url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-DTfgZ8XEyngIt87dq/4ZMsW9KnUK1k+zIeEhNTYpfng=";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ pkg-config meson ninja ];
-  propagatedBuildInputs = [ cairo libsigcxx ];
-  buildInputs = [ fontconfig freetype ]
-  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    ApplicationServices
-  ]);
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "A 2D graphics library with support for multiple output devices";
-
-    longDescription = ''
-      Cairo is a 2D graphics library with support for multiple output
-      devices.  Currently supported output targets include the X
-      Window System, Quartz, Win32, image buffers, PostScript, PDF,
-      and SVG file output.  Experimental backends include OpenGL
-      (through glitz), XCB, BeOS, OS/2, and DirectFB.
-
-      Cairo is designed to produce consistent output on all output
-      media while taking advantage of display hardware acceleration
-      when available (e.g., through the X Render Extension).
-    '';
-
-    homepage = "https://www.cairographics.org/";
-
-    license = with licenses; [ lgpl2Plus mpl10 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/gtkmm/2.x.nix b/pkgs/development/libraries/gtkmm/2.x.nix
index c60ee520e9e4..cbe055234e88 100644
--- a/pkgs/development/libraries/gtkmm/2.x.nix
+++ b/pkgs/development/libraries/gtkmm/2.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm_2_4, cairomm, pangomm, atkmm_1_6 }:
+{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm_2_4, cairomm_1_0, pangomm, atkmm_1_6 }:
 
 stdenv.mkDerivation rec {
   name = "gtkmm-${minVer}.5";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  propagatedBuildInputs = [ glibmm_2_4 gtk2 atkmm_1_6 cairomm pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk2 atkmm_1_6 cairomm_1_0 pangomm ];
 
   doCheck = true;
 
diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
index 70d8ad0ed647..90f9b3c94fe4 100644
--- a/pkgs/development/libraries/gtkmm/3.x.nix
+++ b/pkgs/development/libraries/gtkmm/3.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm_2_4, cairomm, pangomm, atkmm_1_6, epoxy, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm_2_4, cairomm_1_0, pangomm, atkmm_1_6, epoxy, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "gtkmm";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja python3 ];
   buildInputs = [ epoxy ];
 
-  propagatedBuildInputs = [ glibmm_2_4 gtk3 atkmm_1_6 cairomm pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk3 atkmm_1_6 cairomm_1_0 pangomm ];
 
   # https://bugzilla.gnome.org/show_bug.cgi?id=764521
   doCheck = false;
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 96933bea5dff..965ac84aff82 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm_2_4, cairomm, gnome
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm_2_4, cairomm_1_0, gnome
 , ApplicationServices }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
     ApplicationServices
   ];
-  propagatedBuildInputs = [ pango glibmm_2_4 cairomm ];
+  propagatedBuildInputs = [ pango glibmm_2_4 cairomm_1_0 ];
 
   doCheck = true;
 
diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
index 50d5f0f966b6..264a34ee38b5 100644
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ b/pkgs/development/python-modules/graph-tool/2.x.x.nix
@@ -1,4 +1,4 @@
-{ fetchurl, python, cairomm, sparsehash, pycairo, autoreconfHook
+{ fetchurl, python, cairomm_1_0, sparsehash, pycairo, autoreconfHook
 , pkg-config, boost, expat, scipy, cgal, gmp, mpfr
 , gobject-introspection, pygobject3, gtk3, matplotlib, ncurses
 , buildPythonPackage
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     # optional
     sparsehash
     # drawing
-    cairomm
+    cairomm_1_0
     gobject-introspection
     gtk3
     pycairo
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17805a171980..ff214d641b4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15991,8 +15991,8 @@ with pkgs;
 
   cairo = callPackage ../development/libraries/cairo { };
 
-  cairomm = callPackage ../development/libraries/cairomm { };
-
+  cairomm = cairomm_1_0;
+  cairomm_1_0 = callPackage ../development/libraries/cairomm/1.0.nix { };
   cairomm_1_16 = callPackage ../development/libraries/cairomm/1.16.nix {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
