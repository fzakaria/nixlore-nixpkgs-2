From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] glibmm: rename to glibmm_2_4, alias
Date: Mon, 06 Sep 2021 12:43:39 +0000
Message-ID: <136893.patch.1a4fcbe2956c@nixpkgs.nixlore.dev>
In-Reply-To: <136893@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893/commits/1a4fcbe2956cfae1a0fa44c2d7d40839bb8b02ca
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ardour/5.nix          |  4 +-
 pkgs/applications/audio/ardour/default.nix    |  4 +-
 .../audio/easyeffects/default.nix             |  4 +-
 pkgs/applications/audio/guitarix/default.nix  |  4 +-
 pkgs/applications/audio/ingen/default.nix     |  4 +-
 pkgs/applications/audio/paprefs/default.nix   |  4 +-
 pkgs/applications/audio/patchage/default.nix  |  4 +-
 .../audio/pulseeffects-legacy/default.nix     |  4 +-
 .../audio/radiotray-ng/default.nix            |  4 +-
 pkgs/applications/audio/rhvoice/default.nix   |  4 +-
 .../graphics/ahoviewer/default.nix            |  4 +-
 .../graphics/inkscape/default.nix             |  4 +-
 pkgs/applications/graphics/k3d/default.nix    |  6 +--
 .../graphics/synfigstudio/default.nix         |  6 +--
 pkgs/applications/misc/fme/default.nix        |  4 +-
 pkgs/applications/misc/glom/default.nix       |  4 +-
 pkgs/applications/misc/workrave/default.nix   |  4 +-
 .../pidgin-plugins/purple-mm-sms/default.nix  |  4 +-
 .../telegram/kotatogram-desktop/default.nix   |  4 +-
 .../telegram/tdesktop/default.nix             |  4 +-
 .../science/electronics/pulseview/default.nix |  4 +-
 pkgs/desktops/gnome-2/default.nix             |  2 +-
 pkgs/development/libraries/atkmm/1.6.nix      |  4 +-
 pkgs/development/libraries/glibmm/2.4.nix     | 46 +++++++++++++++++++
 pkgs/development/libraries/glibmm/default.nix | 46 -------------------
 .../gstreamer/gstreamermm/default.nix         |  4 +-
 pkgs/development/libraries/gtkmm/2.x.nix      |  4 +-
 pkgs/development/libraries/gtkmm/3.x.nix      |  4 +-
 .../libraries/gtksourceviewmm/4.x.nix         |  4 +-
 .../libraries/gtksourceviewmm/default.nix     |  4 +-
 .../libraries/gtkspellmm/default.nix          |  4 +-
 .../libraries/libgdamm/default.nix            |  4 +-
 .../libraries/libxmlxx/default.nix            |  4 +-
 pkgs/development/libraries/libxmlxx/v3.nix    |  4 +-
 .../development/libraries/pangomm/default.nix |  4 +-
 pkgs/development/tools/libsigrok/default.nix  |  4 +-
 pkgs/development/tools/nemiver/default.nix    |  4 +-
 pkgs/games/performous/default.nix             |  4 +-
 pkgs/misc/lightspark/default.nix              |  4 +-
 pkgs/os-specific/linux/ffado/default.nix      |  4 +-
 pkgs/tools/misc/pcb2gcode/default.nix         |  4 +-
 pkgs/top-level/all-packages.nix               |  8 ++--
 42 files changed, 128 insertions(+), 130 deletions(-)
 create mode 100644 pkgs/development/libraries/glibmm/2.4.nix
 delete mode 100644 pkgs/development/libraries/glibmm/default.nix

diff --git a/pkgs/applications/audio/ardour/5.nix b/pkgs/applications/audio/ardour/5.nix
index b25f9339da13..a67118afe15d 100644
--- a/pkgs/applications/audio/ardour/5.nix
+++ b/pkgs/applications/audio/ardour/5.nix
@@ -8,7 +8,7 @@
 , doxygen
 , fftwSinglePrec
 , flac
-, glibmm
+, glibmm_2_4
 , graphviz
 , gtkmm2
 , libjack2
@@ -83,7 +83,7 @@ in stdenv.mkDerivation rec {
     fftw
     fftwSinglePrec
     flac
-    glibmm
+    glibmm_2_4
     gtkmm2
     libjack2
     liblo
diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index 2bd6cf03cc08..af53673f4c95 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -13,7 +13,7 @@
 , fftwSinglePrec
 , flac
 , glibc
-, glibmm
+, glibmm_2_4
 , graphviz
 , gtkmm2
 , harvid
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     fftw
     fftwSinglePrec
     flac
-    glibmm
+    glibmm_2_4
     gtkmm2
     itstool
     libarchive
diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 1e85d57c3f79..ebc9dfc18abe 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -5,7 +5,7 @@
 , calf
 , fftwFloat
 , glib
-, glibmm
+, glibmm_2_68
 , gtk4
 , gtkmm4
 , itstool
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fftwFloat
     glib
-    glibmm
+    glibmm_2_68
     gtk4
     gtkmm4
     libbs2b
diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
index f90cae115b4e..1170078413bf 100644
--- a/pkgs/applications/audio/guitarix/default.nix
+++ b/pkgs/applications/audio/guitarix/default.nix
@@ -10,7 +10,7 @@
 , gettext
 , glib
 , glib-networking
-, glibmm
+, glibmm_2_4
 , gnome
 , gsettings-desktop-schemas
 , gtk3
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     fftw
     glib
     glib-networking.out
-    glibmm
+    glibmm_2_4
     gnome.adwaita-icon-theme
     gsettings-desktop-schemas
     gtk3
diff --git a/pkgs/applications/audio/ingen/default.nix b/pkgs/applications/audio/ingen/default.nix
index a0defad0da0c..4054fdb4b676 100644
--- a/pkgs/applications/audio/ingen/default.nix
+++ b/pkgs/applications/audio/ingen/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, boost, ganv, glibmm, gtkmm2, libjack2, lilv
+{ lib, stdenv, fetchgit, boost, ganv, glibmm_2_4, gtkmm2, libjack2, lilv
 , lv2, makeWrapper, pkg-config, python3, raul, serd, sord, sratom
 , wafHook
 , suil
@@ -18,7 +18,7 @@ stdenv.mkDerivation  rec {
 
   nativeBuildInputs = [ pkg-config wafHook python3 python3.pkgs.wrapPython ];
   buildInputs = [
-    boost ganv glibmm gtkmm2 libjack2 lilv lv2
+    boost ganv glibmm_2_4 gtkmm2 libjack2 lilv lv2
     python3 raul serd sord sratom suil
   ];
 
diff --git a/pkgs/applications/audio/paprefs/default.nix b/pkgs/applications/audio/paprefs/default.nix
index 64e403001a3d..cfdca5d2fcdf 100644
--- a/pkgs/applications/audio/paprefs/default.nix
+++ b/pkgs/applications/audio/paprefs/default.nix
@@ -5,7 +5,7 @@
 , gettext
 , pkg-config
 , pulseaudioFull
-, glibmm
+, glibmm_2_4
 , gtkmm3
 , wrapGAppsHook
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     pulseaudioFull
-    glibmm
+    glibmm_2_4
     gtkmm3
   ];
 
diff --git a/pkgs/applications/audio/patchage/default.nix b/pkgs/applications/audio/patchage/default.nix
index f37cf8c5b32d..9a3251df5fc4 100644
--- a/pkgs/applications/audio/patchage/default.nix
+++ b/pkgs/applications/audio/patchage/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, alsa-lib, boost, dbus-glib, fetchsvn, ganv, glibmm
+{ lib, stdenv, alsa-lib, boost, dbus-glib, fetchsvn, ganv, glibmm_2_4
 , gtkmm2, libjack2, pkg-config, python2, wafHook
 }:
 
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    alsa-lib boost dbus-glib ganv glibmm gtkmm2 libjack2
+    alsa-lib boost dbus-glib ganv glibmm_2_4 gtkmm2 libjack2
     pkg-config python2 wafHook
   ];
 
diff --git a/pkgs/applications/audio/pulseeffects-legacy/default.nix b/pkgs/applications/audio/pulseeffects-legacy/default.nix
index fad17ac71fde..4b7b5344f65a 100644
--- a/pkgs/applications/audio/pulseeffects-legacy/default.nix
+++ b/pkgs/applications/audio/pulseeffects-legacy/default.nix
@@ -12,7 +12,7 @@
 , pulseaudio
 , gtk3
 , glib
-, glibmm
+, glibmm_2_4
 , gtkmm3
 , lilv
 , lv2
@@ -68,7 +68,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     pulseaudio
     glib
-    glibmm
+    glibmm_2_4
     gtk3
     gtkmm3
     gst_all_1.gstreamer
diff --git a/pkgs/applications/audio/radiotray-ng/default.nix b/pkgs/applications/audio/radiotray-ng/default.nix
index dd3ba17e6334..9a7c541b3362 100644
--- a/pkgs/applications/audio/radiotray-ng/default.nix
+++ b/pkgs/applications/audio/radiotray-ng/default.nix
@@ -9,7 +9,7 @@
 , pcre
 # GUI/Desktop
 , dbus
-, glibmm
+, glibmm_2_4
 , gsettings-desktop-schemas
 , hicolor-icon-theme
 , libappindicator-gtk3
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     boost jsoncpp libbsd pcre
-    glibmm hicolor-icon-theme gsettings-desktop-schemas libappindicator-gtk3 libnotify
+    glibmm_2_4 hicolor-icon-theme gsettings-desktop-schemas libappindicator-gtk3 libnotify
     libxdg_basedir
     lsb-release
     wxGTK
diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index af35ad829dda..1a47ad496b18 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, pkg-config, fetchFromGitHub, sconsPackages
-, python, glibmm, libpulseaudio, libao }:
+, python, glibmm_2_4, libpulseaudio, libao }:
 
 let
   version = "unstable-2018-02-10";
@@ -19,7 +19,7 @@ in stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    python glibmm libpulseaudio libao
+    python glibmm_2_4 libpulseaudio libao
   ];
 
   # SConstruct patch
diff --git a/pkgs/applications/graphics/ahoviewer/default.nix b/pkgs/applications/graphics/ahoviewer/default.nix
index 0459d1d04ac2..779e64ae137f 100644
--- a/pkgs/applications/graphics/ahoviewer/default.nix
+++ b/pkgs/applications/graphics/ahoviewer/default.nix
@@ -1,5 +1,5 @@
 { config, lib, stdenv, fetchFromGitHub, pkg-config, libconfig
-, gtkmm2, glibmm, libxml2, libsecret, curl, libzip
+, gtkmm2, glibmm_2_4, libxml2, libsecret, curl, libzip
 , librsvg, gst_all_1, autoreconfHook, makeWrapper
 , useUnrar ? config.ahoviewer.useUnrar or false, unrar
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
   buildInputs = [
-    glibmm libconfig gtkmm2 glibmm libxml2
+    glibmm_2_4 libconfig gtkmm2 glibmm_2_4 libxml2
     libsecret curl libzip librsvg
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-good
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index c65dfa1b6c08..49b0cf61bbf5 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -9,7 +9,7 @@
 , ghostscript
 , glib
 , glib-networking
-, glibmm
+, glibmm_2_4
 , gsl
 , gspell
 , gtk-mac-integration
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
     gettext
     glib
     glib-networking
-    glibmm
+    glibmm_2_4
     gsl
     gtkmm3
     imagemagick
diff --git a/pkgs/applications/graphics/k3d/default.nix b/pkgs/applications/graphics/k3d/default.nix
index 68e28c5cc886..965464bab48c 100644
--- a/pkgs/applications/graphics/k3d/default.nix
+++ b/pkgs/applications/graphics/k3d/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, ftgl, glew, asciidoc
 , cmake, ninja, libGLU, libGL, zlib, python2, expat, libxml2, libsigcxx, libuuid, freetype
 , libpng, boost, doxygen, cairomm, pkg-config, libjpeg, libtiff
-, gettext, intltool, perl, gtkmm2, glibmm, gtkglext, libXmu }:
+, gettext, intltool, perl, gtkmm2, glibmm_2_4, gtkglext, libXmu }:
 
 stdenv.mkDerivation rec {
   version = "0.8.0.6";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    (fetchpatch { /* glibmm 2.50 fix */
+    (fetchpatch { /* glibmm_2_4 2.50 fix */
       url = "https://github.com/K-3D/k3d/commit/c65889d0652490d88a573e47de7a9324bf27bff2.patch";
       sha256 = "162icv1hicr2dirkb9ijacvg9bhz5j30yfwg7b45ijavk8rns62j";
     })
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
      libGLU libGL zlib python2 expat libxml2 libsigcxx libuuid freetype libpng
      boost cairomm libjpeg libtiff
-     ftgl glew gtkmm2 glibmm gtkglext libXmu
+     ftgl glew gtkmm2 glibmm_2_4 gtkglext libXmu
     ];
 
   #doCheck = false;
diff --git a/pkgs/applications/graphics/synfigstudio/default.nix b/pkgs/applications/graphics/synfigstudio/default.nix
index 2b9fee974b37..0ca588ba33dd 100644
--- a/pkgs/applications/graphics/synfigstudio/default.nix
+++ b/pkgs/applications/graphics/synfigstudio/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, boost, cairo, gettext, glibmm, gtk3, gtkmm3
+{ lib, stdenv, fetchFromGitHub, boost, cairo, gettext, glibmm_2_4, gtk3, gtkmm3
 , libjack2, libsigcxx, libxmlxx, makeWrapper, mlt-qt5, pango, pkg-config
 , imagemagick, intltool, autoreconfHook, which, gnome
 }:
@@ -41,7 +41,7 @@ let
 
     nativeBuildInputs = [ pkg-config autoreconfHook gettext ];
     buildInputs = [
-      ETL boost cairo glibmm mlt-qt5 libsigcxx libxmlxx pango
+      ETL boost cairo glibmm_2_4 mlt-qt5 libsigcxx libxmlxx pango
     ];
 
     meta.broken = true;
@@ -105,7 +105,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ pkg-config autoreconfHook gettext ];
   buildInputs = [
-    ETL boost cairo glibmm gtk3 gtkmm3 imagemagick intltool
+    ETL boost cairo glibmm_2_4 gtk3 gtkmm3 imagemagick intltool
     libjack2 libsigcxx libxmlxx makeWrapper mlt-qt5
     synfig which gnome.adwaita-icon-theme
   ];
diff --git a/pkgs/applications/misc/fme/default.nix b/pkgs/applications/misc/fme/default.nix
index 6f6a143ae8e0..a6a619135fd3 100644
--- a/pkgs/applications/misc/fme/default.nix
+++ b/pkgs/applications/misc/fme/default.nix
@@ -6,7 +6,7 @@
 , bc
 , fluxbox
 , gettext
-, glibmm
+, glibmm_2_4
 , gtkmm2
 , libglademm
 , libsigcxx
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     bc
     fluxbox
-    glibmm
+    glibmm_2_4
     gtkmm2
     libglademm
     libsigcxx
diff --git a/pkgs/applications/misc/glom/default.nix b/pkgs/applications/misc/glom/default.nix
index 47d56288ed2f..45159f1cb58e 100644
--- a/pkgs/applications/misc/glom/default.nix
+++ b/pkgs/applications/misc/glom/default.nix
@@ -19,7 +19,7 @@
 , libepc
 , python3
 , ncurses
-, glibmm
+, glibmm_2_4
 , gtk3
 , openssl
 , gtkmm3
@@ -76,7 +76,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     boost_python
-    glibmm
+    glibmm_2_4
     gtk3
     openssl
     libxmlxx3
diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
index 6b63fde222f8..bd9ca15c1dbb 100644
--- a/pkgs/applications/misc/workrave/default.nix
+++ b/pkgs/applications/misc/workrave/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, wrapGAppsHook
 , autoconf, autoconf-archive, automake, gettext, intltool, libtool, pkg-config
 , libICE, libSM, libXScrnSaver, libXtst, cheetah
-, gobject-introspection, glib, glibmm, gtkmm3, atk, pango, pangomm, cairo
+, gobject-introspection, glib, glibmm_2_4, gtkmm3, atk, pango, pangomm, cairo
 , cairomm , dbus, dbus-glib, gdome2, gstreamer, gst-plugins-base
 , gst-plugins-good, libsigcxx }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libICE libSM libXScrnSaver libXtst cheetah
-    gobject-introspection glib glibmm gtkmm3 atk pango pangomm cairo cairomm
+    gobject-introspection glib glibmm_2_4 gtkmm3 atk pango pangomm cairo cairomm
     dbus dbus-glib gdome2 gstreamer gst-plugins-base gst-plugins-good libsigcxx
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix
index 3bdecf504ceb..85fdc979bd8b 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, glibmm, pidgin, pkg-config, modemmanager, fetchFromGitLab } :
+{ lib, stdenv, glibmm_2_4, pidgin, pkg-config, modemmanager, fetchFromGitLab } :
 
 stdenv.mkDerivation rec {
   pname = "purple-mm-sms";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glibmm pidgin modemmanager ];
+  buildInputs = [ glibmm_2_4 pidgin modemmanager ];
 
   meta = with lib; {
     homepage = "https://source.puri.sm/Librem5/purple-mm-sms";
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index d9f9cd91a52d..f2c39377194d 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -2,7 +2,7 @@
 , pkg-config, cmake, ninja, python3, wrapGAppsHook, wrapQtAppsHook
 , qtbase, qtimageformats, gtk3, libsForQt5, lz4, xxHash
 , ffmpeg, openalSoft, minizip, libopus, alsa-lib, libpulseaudio, range-v3
-, tl-expected, hunspell, glibmm, webkitgtk
+, tl-expected, hunspell, glibmm_2_4, webkitgtk
 # Transitive dependencies:
 , pcre, xorg, util-linux, libselinux, libsepol, epoxy
 , at-spi2-core, libXtst, libthai, libdatrie
@@ -38,7 +38,7 @@ in mkDerivation rec {
   buildInputs = [
     qtbase qtimageformats gtk3 libsForQt5.kwayland libsForQt5.libdbusmenu lz4 xxHash
     ffmpeg openalSoft minizip libopus alsa-lib libpulseaudio range-v3
-    tl-expected hunspell glibmm webkitgtk
+    tl-expected hunspell glibmm_2_4 webkitgtk
     tg_owt
     # Transitive dependencies:
     pcre xorg.libXdmcp util-linux libselinux libsepol epoxy
diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index 7f97e20a85e3..afe80cf8c472 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -25,7 +25,7 @@
 , range-v3
 , tl-expected
 , hunspell
-, glibmm
+, glibmm_2_4
 , webkitgtk
 , jemalloc
 , rnnoise
@@ -114,7 +114,7 @@ mkDerivation rec {
     range-v3
     tl-expected
     hunspell
-    glibmm
+    glibmm_2_4
     webkitgtk
     jemalloc
     rnnoise
diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
index e9496ce60c22..8dc5586af891 100644
--- a/pkgs/applications/science/electronics/pulseview/default.nix
+++ b/pkgs/applications/science/electronics/pulseview/default.nix
@@ -1,5 +1,5 @@
 { mkDerivation, lib, fetchurl, fetchpatch, pkg-config, cmake, glib, boost, libsigrok
-, libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm
+, libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm_2_4
 , pcre, librevisa, python3, qtbase, qtsvg
 }:
 
@@ -15,7 +15,7 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [
-    glib boost libsigrok libsigrokdecode libserialport libzip udev libusb1 libftdi1 glibmm
+    glib boost libsigrok libsigrokdecode libserialport libzip udev libusb1 libftdi1 glibmm_2_4
     pcre librevisa python3
     qtbase qtsvg
   ];
diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index f40049abad04..93b7da6e5318 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -71,7 +71,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 } // lib.optionalAttrs (config.allowAliases or true) {
   inherit (pkgs)
     # GTK Libs
-    glib glibmm atk atkmm_1_6 cairo pango pangomm gdk_pixbuf gtkmm2 libcanberra-gtk2
+    glib glibmm_2_4 atk atkmm_1_6 cairo pango pangomm gdk_pixbuf gtkmm2 libcanberra-gtk2
 
     # Included for backwards compatibility
     libsoup libwnck2 gtk-doc gnome-doc-utils rarian
diff --git a/pkgs/development/libraries/atkmm/1.6.nix b/pkgs/development/libraries/atkmm/1.6.nix
index 0657a340d0b6..c95ddccd841b 100644
--- a/pkgs/development/libraries/atkmm/1.6.nix
+++ b/pkgs/development/libraries/atkmm/1.6.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, atk, glibmm, pkg-config, gnome, meson, ninja, python3 }:
+{ lib, stdenv, fetchurl, atk, glibmm_2_4, pkg-config, gnome, meson, ninja, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "atkmm";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  propagatedBuildInputs = [ atk glibmm ];
+  propagatedBuildInputs = [ atk glibmm_2_4 ];
 
   nativeBuildInputs = [ pkg-config meson python3 ninja ];
 
diff --git a/pkgs/development/libraries/glibmm/2.4.nix b/pkgs/development/libraries/glibmm/2.4.nix
new file mode 100644
index 000000000000..7ff70281ac52
--- /dev/null
+++ b/pkgs/development/libraries/glibmm/2.4.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv, fetchurl, pkg-config, gnum4, glib, libsigcxx, gnome, darwin, meson, ninja }:
+
+stdenv.mkDerivation rec {
+  pname = "glibmm";
+  version = "2.66.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-ab1rUydxbKL1EatYCpaf178M0sJM4V4dDlMFktP/IJw=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gnum4
+    glib # for glib-compile-schemas
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+  ]);
+  propagatedBuildInputs = [ glib libsigcxx ];
+
+  doCheck = false; # fails. one test needs the net, another /etc/fstab
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    description = "C++ interface to the GLib library";
+
+    homepage = "https://gtkmm.org/";
+
+    license = licenses.lgpl2Plus;
+
+    maintainers = with maintainers; [raskin];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/glibmm/default.nix b/pkgs/development/libraries/glibmm/default.nix
deleted file mode 100644
index 7ff70281ac52..000000000000
--- a/pkgs/development/libraries/glibmm/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, gnum4, glib, libsigcxx, gnome, darwin, meson, ninja }:
-
-stdenv.mkDerivation rec {
-  pname = "glibmm";
-  version = "2.66.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-ab1rUydxbKL1EatYCpaf178M0sJM4V4dDlMFktP/IJw=";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gnum4
-    glib # for glib-compile-schemas
-  ];
-
-  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    Cocoa
-  ]);
-  propagatedBuildInputs = [ glib libsigcxx ];
-
-  doCheck = false; # fails. one test needs the net, another /etc/fstab
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "C++ interface to the GLib library";
-
-    homepage = "https://gtkmm.org/";
-
-    license = licenses.lgpl2Plus;
-
-    maintainers = with maintainers; [raskin];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 7123aa0d3ac1..25288eebb937 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, file, glibmm, gst_all_1, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, file, glibmm_2_4, gst_all_1, gnome }:
 stdenv.mkDerivation rec {
   pname = "gstreamermm";
   version = "1.10.0";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config file ];
 
-  propagatedBuildInputs = [ glibmm gst_all_1.gst-plugins-base ];
+  propagatedBuildInputs = [ glibmm_2_4 gst_all_1.gst-plugins-base ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/gtkmm/2.x.nix b/pkgs/development/libraries/gtkmm/2.x.nix
index e3c164bab30f..c60ee520e9e4 100644
--- a/pkgs/development/libraries/gtkmm/2.x.nix
+++ b/pkgs/development/libraries/gtkmm/2.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm, cairomm, pangomm, atkmm_1_6 }:
+{ lib, stdenv, fetchurl, pkg-config, gtk2, glibmm_2_4, cairomm, pangomm, atkmm_1_6 }:
 
 stdenv.mkDerivation rec {
   name = "gtkmm-${minVer}.5";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  propagatedBuildInputs = [ glibmm gtk2 atkmm_1_6 cairomm pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk2 atkmm_1_6 cairomm pangomm ];
 
   doCheck = true;
 
diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
index 831842b60268..70d8ad0ed647 100644
--- a/pkgs/development/libraries/gtkmm/3.x.nix
+++ b/pkgs/development/libraries/gtkmm/3.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm, cairomm, pangomm, atkmm_1_6, epoxy, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, gtk3, glibmm_2_4, cairomm, pangomm, atkmm_1_6, epoxy, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "gtkmm";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja python3 ];
   buildInputs = [ epoxy ];
 
-  propagatedBuildInputs = [ glibmm gtk3 atkmm_1_6 cairomm pangomm ];
+  propagatedBuildInputs = [ glibmm_2_4 gtk3 atkmm_1_6 cairomm pangomm ];
 
   # https://bugzilla.gnome.org/show_bug.cgi?id=764521
   doCheck = false;
diff --git a/pkgs/development/libraries/gtksourceviewmm/4.x.nix b/pkgs/development/libraries/gtksourceviewmm/4.x.nix
index 3011a126c10d..457527e00953 100644
--- a/pkgs/development/libraries/gtksourceviewmm/4.x.nix
+++ b/pkgs/development/libraries/gtksourceviewmm/4.x.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtkmm3, glibmm, gtksourceview4, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, gtkmm3, glibmm_2_4, gtksourceview4, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "gtksourceviewmm";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  propagatedBuildInputs = [ glibmm gtkmm3 gtksourceview4 ];
+  propagatedBuildInputs = [ glibmm_2_4 gtkmm3 gtksourceview4 ];
 
   meta = with lib; {
     platforms = platforms.linux;
diff --git a/pkgs/development/libraries/gtksourceviewmm/default.nix b/pkgs/development/libraries/gtksourceviewmm/default.nix
index 2b9124032590..84842fe9ccfe 100644
--- a/pkgs/development/libraries/gtksourceviewmm/default.nix
+++ b/pkgs/development/libraries/gtksourceviewmm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, gtkmm3, glibmm, gtksourceview3, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, gtkmm3, glibmm_2_4, gtksourceview3, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "gtksourceviewmm";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glibmm gtkmm3 gtksourceview3 ];
+  buildInputs = [ glibmm_2_4 gtkmm3 gtksourceview3 ];
 
   meta = with lib; {
     platforms = platforms.unix;
diff --git a/pkgs/development/libraries/gtkspellmm/default.nix b/pkgs/development/libraries/gtkspellmm/default.nix
index 31380b5ab793..44679a907271 100644
--- a/pkgs/development/libraries/gtkspellmm/default.nix
+++ b/pkgs/development/libraries/gtkspellmm/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl
 , pkg-config
-, gtk3, glib, glibmm, gtkmm3, gtkspell3
+, gtk3, glib, glibmm_2_4, gtkmm3, gtkspell3
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    gtk3 glib glibmm gtkmm3
+    gtk3 glib glibmm_2_4 gtkmm3
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/libgdamm/default.nix b/pkgs/development/libraries/libgdamm/default.nix
index ad5e0cbecd6e..5d153927e6ba 100644
--- a/pkgs/development/libraries/libgdamm/default.nix
+++ b/pkgs/development/libraries/libgdamm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, glibmm, libgda, libxml2, gnome
+{ lib, stdenv, fetchurl, pkg-config, glibmm_2_4, libgda, libxml2, gnome
 , mysqlSupport ? false
 , postgresSupport ? false }:
 
@@ -18,7 +18,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glibmm libxml2 ];
+  buildInputs = [ glibmm_2_4 libxml2 ];
   propagatedBuildInputs = [ gda ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 67c5a0794ed5..6cd325d35374 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, libxml2, glibmm, perl, gnome }:
+{ lib, stdenv, fetchurl, pkg-config, libxml2, glibmm_2_4, perl, gnome }:
 
 stdenv.mkDerivation rec {
   pname = "libxml++";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config perl ];
 
-  propagatedBuildInputs = [ libxml2 glibmm ];
+  propagatedBuildInputs = [ libxml2 glibmm_2_4 ];
 
   passthru = {
     updateScript = gnome.updateScript {
diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index 41c842220c7d..02f052e521a1 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, libxml2, glibmm, perl }:
+{ lib, stdenv, fetchurl, pkg-config, libxml2, glibmm_2_4, perl }:
 
 stdenv.mkDerivation rec {
   pname = "libxml++";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config perl ];
 
-  buildInputs = [ glibmm ];
+  buildInputs = [ glibmm_2_4 ];
 
   propagatedBuildInputs = [ libxml2 ];
 
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index afb79c7eafed..96933bea5dff 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm, cairomm, gnome
+{ lib, stdenv, fetchurl, pkg-config, meson, ninja, python3, pango, glibmm_2_4, cairomm, gnome
 , ApplicationServices }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
     ApplicationServices
   ];
-  propagatedBuildInputs = [ pango glibmm cairomm ];
+  propagatedBuildInputs = [ pango glibmm_2_4 cairomm ];
 
   doCheck = true;
 
diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
index 9db3df428232..5dd1f53f1264 100644
--- a/pkgs/development/tools/libsigrok/default.nix
+++ b/pkgs/development/tools/libsigrok/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, libzip, glib, libusb1, libftdi1, check
-, libserialport, librevisa, doxygen, glibmm, python3
+, libserialport, librevisa, doxygen, glibmm_2_4, python3
 , version ? "0.5.1", sha256 ? "171b553dir5gn6w4f7n37waqk62nq2kf1jykx4ifjacdz5xdw3z4", doInstallCheck ? true
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ doxygen pkg-config python3 ];
-  buildInputs = [ libzip glib libusb1 libftdi1 check libserialport librevisa glibmm ];
+  buildInputs = [ libzip glib libusb1 libftdi1 check libserialport librevisa glibmm_2_4 ];
 
   strictDeps = true;
 
diff --git a/pkgs/development/tools/nemiver/default.nix b/pkgs/development/tools/nemiver/default.nix
index 7894dfe797d6..966fe14844df 100644
--- a/pkgs/development/tools/nemiver/default.nix
+++ b/pkgs/development/tools/nemiver/default.nix
@@ -11,7 +11,7 @@
 , boost
 , sqlite
 , libgtop
-, glibmm
+, glibmm_2_4
 , gtkmm3
 , vte
 , gtksourceview
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     boost
     sqlite
     libgtop
-    glibmm
+    glibmm_2_4
     gtkmm3
     vte
     gtksourceview
diff --git a/pkgs/games/performous/default.nix b/pkgs/games/performous/default.nix
index dce771faec17..b4b65e4b0d90 100644
--- a/pkgs/games/performous/default.nix
+++ b/pkgs/games/performous/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, gettext
-, glibmm, libxmlxx, pango, librsvg
+, glibmm_2_4, libxmlxx, pango, librsvg
 , SDL2, glew, boost, ffmpeg, portaudio, epoxy
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config gettext ];
 
   buildInputs = [
-    glibmm libxmlxx pango librsvg
+    glibmm_2_4 libxmlxx pango librsvg
     SDL2 glew boost ffmpeg portaudio epoxy
   ];
 }
diff --git a/pkgs/misc/lightspark/default.nix b/pkgs/misc/lightspark/default.nix
index a00e784df09e..aec7381303d9 100644
--- a/pkgs/misc/lightspark/default.nix
+++ b/pkgs/misc/lightspark/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, cmake, curl, zlib, ffmpeg, glew, pcre
 , rtmpdump, cairo, boost, SDL2, SDL2_mixer, libjpeg, pango, xz, nasm
-, llvm, glibmm
+, llvm, glibmm_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl zlib ffmpeg glew pcre rtmpdump cairo boost SDL2 SDL2_mixer libjpeg
-    pango xz nasm llvm glibmm
+    pango xz nasm llvm glibmm_2_4
   ];
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index e23591168f6e..805fe9d29553 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -4,7 +4,7 @@
 , dbus_cplusplus
 , desktop-file-utils
 , fetchurl
-, glibmm
+, glibmm_2_4
 , kernel
 , libavc1394
 , libconfig
@@ -70,7 +70,7 @@ mkDerivation rec {
   buildInputs = [
     dbus
     dbus_cplusplus
-    glibmm
+    glibmm_2_4
     libavc1394
     libconfig
     libiec61883
diff --git a/pkgs/tools/misc/pcb2gcode/default.nix b/pkgs/tools/misc/pcb2gcode/default.nix
index 48fc7bc32b41..ca478a5ad682 100644
--- a/pkgs/tools/misc/pcb2gcode/default.nix
+++ b/pkgs/tools/misc/pcb2gcode/default.nix
@@ -4,7 +4,7 @@
 , autoreconfHook
 , pkg-config
 , boost
-, glibmm
+, glibmm_2_4
 , gtkmm2
 , gerbv
 , librsvg
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
-  buildInputs = [ boost glibmm gtkmm2 gerbv librsvg ];
+  buildInputs = [ boost glibmm_2_4 gtkmm2 gerbv librsvg ];
 
   postPatch = ''
     substituteInPlace ./Makefile.am \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47c8b91ef0f3..17805a171980 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15965,8 +15965,8 @@ with pkgs;
     dbus = dbus.override { systemd = null; };
   });
 
-  glibmm = callPackage ../development/libraries/glibmm { };
-
+  glibmm = glibmm_2_4;
+  glibmm_2_4 = callPackage ../development/libraries/glibmm/2.4.nix { };
   glibmm_2_68 = callPackage ../development/libraries/glibmm/2.68.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
@@ -20281,9 +20281,7 @@ with pkgs;
 
   libpulseaudio = libpulseaudio-vanilla;
 
-  easyeffects = callPackage ../applications/audio/easyeffects {
-    glibmm = glibmm_2_68;
-  };
+  easyeffects = callPackage ../applications/audio/easyeffects { };
 
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy {
     boost = boost172;
