From: "Felix Andreas" <felix.andreas95@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zrythm 1.0.0-alpha.19.0.1
Date: Tue, 06 Jul 2021 16:02:14 +0000
Message-ID: <129457.patch.38185e8b99c1@nixpkgs.nixlore.dev>
In-Reply-To: <129457@nixpkgs.nixlore.dev>
References: <129457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129457/commits/38185e8b99c1b48768fb3fce78c8beb311cbeb8f
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix    | 50 +++++++++++++++----
 .../libraries/libaudec/default.nix            |  4 +-
 .../libraries/libcyaml/default.nix            |  4 +-
 3 files changed, 44 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index f15410d5f86c..5712fdd74753 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -1,20 +1,28 @@
 { stdenv
+, lib
 , fetchFromGitHub
 , SDL2
 , alsaLib
 , libaudec
 , bash
 , bash-completion
+, breeze-icons
 , carla
 , chromaprint
+, epoxy
 , ffmpeg
 , fftw
 , fftwFloat
+, flex
 , git
+, glib
 , gtk3
 , gtksourceview3
+, gtksourceview4
 , guile
+, graphviz
 , help2man
+, libbacktrace
 , libcyaml
 , libgtop
 , libjack2
@@ -23,12 +31,15 @@
 , libxml2
 , libyaml
 , lilv
+, lv2
 , meson
 , ninja
 , pandoc
 , pcre
+, pcre2
 , pkg-config
 , python3
+, reproc
 , rtaudio
 , rtmidi
 , rubberband
@@ -38,24 +49,26 @@
 , texi2html
 , wrapGAppsHook
 , xdg_utils
+, xxHash
+, zstd
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "v1.0.0-alpha.18.2.1";
+  version = "1.0.0-alpha.19.0.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "0ps5rvpb21ndi4ja487j478r80ha68id75xp30ck2wvcv8i18z9l";
+    sha256 = "sha256-wNkciSDOb82zlHDUck+mN6WSzbAFP6XJDExbbuZ+E94=";
   };
 
   nativeBuildInputs = [
-    libaudec
     git
     gtk3
     help2man
+    libaudec
     libxml2
     meson
     ninja
@@ -73,11 +86,18 @@ stdenv.mkDerivation rec {
     bash-completion
     carla
     chromaprint
+    epoxy
     ffmpeg
     fftw
     fftwFloat
+    flex
+    breeze-icons
+    glib
     gtksourceview3
+    gtksourceview4
+    graphviz
     guile
+    libbacktrace
     libcyaml
     libgtop
     libjack2
@@ -85,7 +105,10 @@ stdenv.mkDerivation rec {
     libsndfile
     libyaml
     lilv
+    lv2
     pcre
+    pcre2
+    reproc
     rtaudio
     rtmidi
     rubberband
@@ -93,6 +116,8 @@ stdenv.mkDerivation rec {
     sord
     sratom
     xdg_utils
+    xxHash
+    zstd
   ];
 
   mesonFlags = [
@@ -101,19 +126,24 @@ stdenv.mkDerivation rec {
     "-Denable_rtaudio=true"
     "-Denable_sdl=true"
     "-Dmanpage=true"
-    "-Duser_manual=true"
+    # "-Duser_manual=true" # needs sphinx-intl
+    "-Dlsp_dsp=disabled"
   ];
 
-  postPatch = ''
-    chmod +x resources/gen_gtk_resources_xml_wrap.sh # patchShebangs only works on executable files
-    patchShebangs resources/gen_gtk_resources_xml_wrap.sh
+  NIX_LDFLAGS = ''
+    -lfftw3_threads -lfftw3f_threads
   '';
 
-  preInstall = ''
-    patchShebangs meson_post_install_wrap.sh # gets created during build.
+  postPatch = ''
+    patchShebangs ext/sh-manpage-completions/run.sh
+    patchShebangs scripts/generic_guile_wrap.sh
+    chmod +x scripts/meson-post-install.sh # patchShebangs only works on executable files
+    patchShebangs scripts/meson-post-install.sh
+    patchShebangs tools/check_have_unlimited_memlock.sh
   '';
 
-  meta = with stdenv.lib; {
+
+  meta = with lib; {
     homepage = "https://www.zrythm.org";
     description = "highly automated and intuitive digital audio workstation";
     maintainers = [ maintainers.magnetophon ];
diff --git a/pkgs/development/libraries/libaudec/default.nix b/pkgs/development/libraries/libaudec/default.nix
index a243e56c2fe3..700e7bb26245 100644
--- a/pkgs/development/libraries/libaudec/default.nix
+++ b/pkgs/development/libraries/libaudec/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libaudec";
-  version = "0.2.4";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "zrythm";
     repo = "libaudec";
     rev = "v${version}";
-    sha256 = "1570m2dfia17dbkhd2qhx8jjihrpm7g8nnyg6n4wif4vv229s7dz";
+    sha256 = "8morbrq8zG+2N3ruMeJa85ci9P0wPQOfZ5H56diFEAo=";
   };
 
   buildInputs = [ libsndfile libsamplerate ];
diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
index b316b6b63956..0fabdb49ca11 100644
--- a/pkgs/development/libraries/libcyaml/default.nix
+++ b/pkgs/development/libraries/libcyaml/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libcyaml";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "tlsa";
     repo = "libcyaml";
     rev = "v${version}";
-    sha256 = "0428p0rwq71nhh5nzcbapsbrjxa0x5l6h6ns32nxv7j624f0zd93";
+    sha256 = "sha256-LtU1r95YoLuQ2JCphxbMojxKyXnt50XEARGUPftLgsU=";
   };
 
   buildInputs = [ libyaml ];
