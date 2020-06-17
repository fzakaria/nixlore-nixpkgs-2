From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Merge the zmusic source into the gzdoom source.
Date: Wed, 17 Jun 2020 21:36:35 +0000
Message-ID: <90690.patch.c3b9de661100@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690/commits/c3b9de6611008709f7c6a58c6e44df7e2ecc3753
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this is how they expect zmusic to be added. Why this isn't a submodule, I don't know.
---
 pkgs/games/gzdoom/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 9810c09e48e3..64945f01c84d 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -2,17 +2,13 @@
 , openal, fluidsynth_1, soundfont-fluid, libGL, SDL2
 , bzip2, zlib, libjpeg, libsndfile, mpg123, game-music-emu }:
 
-zmusic = stdenv.mkDerivation {
-  pname = "zmusic";
-  version = "1.1.0";
-  
-  src = fetchFromGitHub {
+zmusic-src = fetchFromGitHub {
     owner = "coelckers";
     repo = "zmusic";
     rev = "${version}";
     sha256 = "0cr48xdyg4d7wckxp3vvxyw7axzyik79p72yv1i1lyacbj04advk";
-  };
-}
+  }
+
 
 stdenv.mkDerivation rec {
   pname = "gzdoom";
@@ -26,10 +22,12 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  prePatch = ''cp -r ${zmusic-source} ./libraries/zmusic'';
+
   nativeBuildInputs = [ cmake makeWrapper ];
   buildInputs = [
     SDL2 libGL openal fluidsynth_1 bzip2 zlib libjpeg libsndfile mpg123
-    game-music-emu zmusic
+    game-music-emu
   ];
 
   enableParallelBuilding = true;
