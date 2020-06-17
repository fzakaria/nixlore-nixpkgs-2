From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Add zmusic derivation
Date: Wed, 17 Jun 2020 21:36:32 +0000
Message-ID: <90690.patch.ad7ff8f12305@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690/commits/ad7ff8f123054709bc561b719491b08b84aea596
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since zmusic isn't actually a submodule, we have to derive it ourselves and pass it as a buildInput.
---
 pkgs/games/gzdoom/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 97f9d007bcc6..3d3d490c2cf8 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -2,6 +2,18 @@
 , openal, fluidsynth_1, soundfont-fluid, libGL, SDL2
 , bzip2, zlib, libjpeg, libsndfile, mpg123, game-music-emu }:
 
+zmusic = stdenv.mkDerivation {
+  pname = "zmusic";
+  version = "1.1.0";
+  
+  src = fetchFromGitHub {
+    owner = "coelckers";
+    repo = "zmusic";
+    rev = "${version}";
+    sha256 = "0cr48xdyg4d7wckxp3vvxyw7axzyik79p72yv1i1lyacbj04advk";
+  }
+}
+
 stdenv.mkDerivation rec {
   pname = "gzdoom";
   version = "4.4.2";
@@ -17,7 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake makeWrapper ];
   buildInputs = [
     SDL2 libGL openal fluidsynth_1 bzip2 zlib libjpeg libsndfile mpg123
-    game-music-emu
+    game-music-emu zmusic
   ];
 
   enableParallelBuilding = true;
