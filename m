From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openttd: add some missing dependencies
Date: Mon, 07 Aug 2023 06:30:29 +0000
Message-ID: <247671.patch.91f0306d6763@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671/commits/91f0306d676363f90fbcf9dd7a2d5601dff3d99e
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 7e91b69d700f..19a856924d3d 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, fetchzip, cmake, SDL2, libpng, zlib, xz, freetype, fontconfig
-, withOpenGFX ? true, withOpenSFX ? true, withOpenMSX ? true
-, withFluidSynth ? true, audioDriver ? "alsa", fluidsynth, soundfont-fluid, procps
-, writeScriptBin, makeWrapper, runtimeShell
-}:
+{ lib, stdenv, fetchurl, fetchzip, cmake, SDL2, libpng, zlib, xz, freetype
+, fontconfig, nlohmann_json, curl, pkg-config, harfbuzz, icu, withOpenGFX ? true
+, withOpenSFX ? true, withOpenMSX ? true, withFluidSynth ? true
+, audioDriver ? "alsa", fluidsynth, soundfont-fluid, procps, writeScriptBin
+, makeWrapper, runtimeShell }:
 
 let
   opengfx = fetchzip {
@@ -36,9 +36,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-Kh3roBv+WOIYiHn0UMP6TzgZJxq0m/NI3WZUXwQNFG8=";
   };
 
-  nativeBuildInputs = [ cmake makeWrapper ];
-  buildInputs = [ SDL2 libpng xz zlib freetype fontconfig ]
-    ++ lib.optionals withFluidSynth [ fluidsynth soundfont-fluid ];
+  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
+  buildInputs = [
+    SDL2 libpng xz zlib freetype fontconfig
+    nlohmann_json curl harfbuzz.dev icu.dev
+  ] ++ lib.optionals withFluidSynth [ fluidsynth soundfont-fluid ];
 
   prefixKey = "--prefix-dir=";
 
