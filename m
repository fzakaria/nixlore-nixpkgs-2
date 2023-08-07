From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openttd: add harfbuzz again, remove lzo
Date: Mon, 07 Aug 2023 06:30:31 +0000
Message-ID: <247671.patch.f5d3c03833cb@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671/commits/f5d3c03833cb77c6c33fb7e27578aea129f6f962
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 7de9ef20e7d2..6122b586770e 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, fetchzip, cmake, pkg-config
-, SDL2, libpng, zlib, xz, lzo, freetype, fontconfig
-, nlohmann_json, curl, icu, expat, glib, pcre2
+, SDL2, libpng, zlib, xz, freetype, fontconfig
+, nlohmann_json, curl, icu, harfbuzz, expat, glib, pcre2
 , withOpenGFX ? true, withOpenSFX ? true, withOpenMSX ? true
 , withFluidSynth ? true, audioDriver ? "alsa"
 , fluidsynth, soundfont-fluid, libsndfile
@@ -41,8 +41,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config makeWrapper ];
   buildInputs = [
-    SDL2 libpng xz zlib lzo freetype fontconfig
-    nlohmann_json curl icu expat glib pcre2
+    SDL2 libpng xz zlib freetype fontconfig
+    nlohmann_json curl icu harfbuzz expat glib pcre2
   ] ++ lib.optionals withFluidSynth [
     fluidsynth soundfont-fluid libsndfile
     flac libogg libvorbis libopus libmpg123 pulseaudio alsa-lib libjack2
@@ -50,6 +50,10 @@ stdenv.mkDerivation rec {
 
   prefixKey = "--prefix-dir=";
 
+  configureFlags = [
+    "--without-liblzo2"
+  ];
+
   postInstall = ''
     ${lib.optionalString withOpenGFX ''
       cp ${opengfx}/*.tar $out/share/games/openttd/baseset
