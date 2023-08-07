From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openttd: add some more missing dependencies
Date: Mon, 07 Aug 2023 06:30:30 +0000
Message-ID: <247671.patch.b47703b6a027@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671/commits/b47703b6a027c151a575f4b7b71fd4adc9218972
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 19a856924d3d..7de9ef20e7d2 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -1,8 +1,11 @@
-{ lib, stdenv, fetchurl, fetchzip, cmake, SDL2, libpng, zlib, xz, freetype
-, fontconfig, nlohmann_json, curl, pkg-config, harfbuzz, icu, withOpenGFX ? true
-, withOpenSFX ? true, withOpenMSX ? true, withFluidSynth ? true
-, audioDriver ? "alsa", fluidsynth, soundfont-fluid, procps, writeScriptBin
-, makeWrapper, runtimeShell }:
+{ lib, stdenv, fetchurl, fetchzip, cmake, pkg-config
+, SDL2, libpng, zlib, xz, lzo, freetype, fontconfig
+, nlohmann_json, curl, icu, expat, glib, pcre2
+, withOpenGFX ? true, withOpenSFX ? true, withOpenMSX ? true
+, withFluidSynth ? true, audioDriver ? "alsa"
+, fluidsynth, soundfont-fluid, libsndfile
+, flac, libogg, libvorbis, libopus, libmpg123, pulseaudio, alsa-lib, libjack2
+, procps, writeScriptBin, makeWrapper, runtimeShell }:
 
 let
   opengfx = fetchzip {
@@ -38,16 +41,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config makeWrapper ];
   buildInputs = [
-    SDL2 libpng xz zlib freetype fontconfig
-    nlohmann_json curl harfbuzz.dev icu.dev
-  ] ++ lib.optionals withFluidSynth [ fluidsynth soundfont-fluid ];
+    SDL2 libpng xz zlib lzo freetype fontconfig
+    nlohmann_json curl icu expat glib pcre2
+  ] ++ lib.optionals withFluidSynth [
+    fluidsynth soundfont-fluid libsndfile
+    flac libogg libvorbis libopus libmpg123 pulseaudio alsa-lib libjack2
+  ];
 
   prefixKey = "--prefix-dir=";
 
-  configureFlags = [
-    "--without-liblzo2"
-  ];
-
   postInstall = ''
     ${lib.optionalString withOpenGFX ''
       cp ${opengfx}/*.tar $out/share/games/openttd/baseset
