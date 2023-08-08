From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuxpaint: netpbm for tuxpaint-import
Date: Tue, 08 Aug 2023 19:45:26 +0000
Message-ID: <248007.patch.b08692668f61@nixpkgs.nixlore.dev>
In-Reply-To: <248007@nixpkgs.nixlore.dev>
References: <248007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248007/commits/b08692668f619d65ade5e2c3b3b3ceae5c970c33
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tuxpaint/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
index 159fe6c571dc..62c31b371016 100644
--- a/pkgs/games/tuxpaint/default.nix
+++ b/pkgs/games/tuxpaint/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, SDL2, SDL2_gfx, SDL2_image, SDL2_ttf, SDL2_mixer
 , SDL2_Pango, libpng, freetype, pango, libimagequant, cairo, librsvg, gettext
-, libpaper, fribidi, pkg-config, gperf, imagemagick
+, libpaper, fribidi, pkg-config, gperf, imagemagick, netpbm, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     SDL2 SDL2_gfx SDL2_image SDL2_ttf SDL2_mixer SDL2_Pango libpng cairo
     libimagequant librsvg gettext libpaper fribidi pkg-config gperf
-    imagemagick pango freetype
+    imagemagick pango freetype makeWrapper
   ];
   hardeningDisable = [ "format" ];
   makeFlags = [ "GPERF=${gperf}/bin/gperf"
@@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
     cd tuxpaint-stamps-*
     make install-all PREFIX=$out
     rm -rf $out/share/tuxpaint/stamps/military
+
+    # Requirements for tuxpaint-import
+    wrapProgram $out/bin/tuxpaint-import \
+    --prefix PATH : ${lib.makeBinPath [ netpbm ]}
   '';
 
   enableParallelBuilding = true;
