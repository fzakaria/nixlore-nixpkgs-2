From: "Alain Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Sat, 10 Sep 2022 23:36:26 +0000
Message-ID: <190730.patch.31360c6be39d@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730/commits/31360c6be39d8c2908ee31611f37e678f57bf783
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix #184839
- use dontUseCmakeConfigure
---
 pkgs/applications/audio/zrythm/default.nix | 29 ++++++++++++++++------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 9500c63a7af3..81f77e153995 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -3,14 +3,15 @@
 , fetchFromGitHub
 , SDL2
 , alsa-lib
-, libaudec
 , bash-completion
+, boost
 , breeze-icons
 , carla
 , chromaprint
 , cmake
 , curl
 , dconf
+, dbus
 , libepoxy
 , fftw
 , fftwFloat
@@ -23,10 +24,13 @@
 , help2man
 , json-glib
 , jq
+, libadwaita
+, libaudec
 , libbacktrace
 , libcyaml
 , libgtop
 , libjack2
+, libpanel
 , libpulseaudio
 , libsamplerate
 , libsndfile
@@ -48,29 +52,34 @@
 , rubberband
 , serd
 , sord
+, sox
 , sratom
 , texi2html
 , wrapGAppsHook
 , xdg-utils
 , xxHash
 , vamp-plugin-sdk
+, zix
 , zstd
-, libadwaita
 , sassc
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-alpha.28.1.3";
+  version = "1.0.0-beta.3.4.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ERE7I6E3+RmmpnZEtcJL/1v9a37IwFauVsbJvI9gsRQ=";
+    hash = "sha256-J5yS33vShq/xQI2lNWGvskXp8fCBn0gqb4adG16Fnnw=";
   };
 
+  # this uses meson to build, but requires cmake for dependency detection
+  dontUseCmakeConfigure = true;
+
   nativeBuildInputs = [
+    cmake
     help2man
     jq
     libaudec
@@ -83,17 +92,18 @@ stdenv.mkDerivation rec {
     python3.pkgs.sphinx
     texi2html
     wrapGAppsHook
-    cmake
   ];
 
   buildInputs = [
     SDL2
     alsa-lib
     bash-completion
+    boost
     carla
     chromaprint
     curl
     dconf
+    dbus
     libepoxy
     fftw
     fftwFloat
@@ -105,10 +115,12 @@ stdenv.mkDerivation rec {
     graphviz
     guile
     json-glib
+    libadwaita
     libbacktrace
     libcyaml
     libgtop
     libjack2
+    libpanel
     libpulseaudio
     libsamplerate
     libsndfile
@@ -124,12 +136,13 @@ stdenv.mkDerivation rec {
     rubberband
     serd
     sord
+    sox
     sratom
     vamp-plugin-sdk
     xdg-utils
     xxHash
+    zix
     zstd
-    libadwaita
     sassc
   ];
 
@@ -148,6 +161,7 @@ stdenv.mkDerivation rec {
   NIX_LDFLAGS = ''
     -lfftw3_threads -lfftw3f_threads
   '';
+  GUILE_AUTO_COMPILE = 0;
 
   dontStrip = true;
 
@@ -160,7 +174,8 @@ stdenv.mkDerivation rec {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
-             )
+      --prefix XDG_DATA_DIRS : "${breeze-icons}/share"
+    )
   '';
 
   meta = with lib; {
