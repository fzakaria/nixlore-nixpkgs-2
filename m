From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tuxpaint: 0.9.28 -> 0.9.31
Date: Tue, 08 Aug 2023 19:45:24 +0000
Message-ID: <248007.patch.1dcf5af19d3a@nixpkgs.nixlore.dev>
In-Reply-To: <248007@nixpkgs.nixlore.dev>
References: <248007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248007/commits/1dcf5af19d3a90d2e0022c9c8c964a24339be556
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tuxpaint/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
index e03079bf60dd..1d7543199d2d 100644
--- a/pkgs/games/tuxpaint/default.nix
+++ b/pkgs/games/tuxpaint/default.nix
@@ -1,20 +1,21 @@
-{ lib, stdenv, fetchurl, SDL, SDL_gfx, SDL_image, SDL_ttf, SDL_mixer, libpng
-, libimagequant, cairo, librsvg, gettext, libpaper, fribidi, pkg-config, gperf
-, imagemagick
+{ lib, stdenv, fetchurl, SDL2, SDL2_gfx, SDL2_image, SDL2_ttf, SDL2_mixer
+, SDL2_Pango, libpng, freetype, pango, libimagequant, cairo, librsvg, gettext
+, libpaper, fribidi, pkg-config, gperf, imagemagick
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.9.28";
+  version = "0.9.31";
   pname = "tuxpaint";
 
   src = fetchurl {
-    url = "mirror://sourceforge/tuxpaint/${version}/${pname}-${version}-sdl1.tar.gz";
-    sha256 = "sha256-b4Ru9GqyGf2jMmM24szGXO2vbSxCwvPmA6tgEUWhhos=";
+    url = "mirror://sourceforge/tuxpaint/${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-GoXAT6XJrms//Syo+oaoTAyLRitQWfofwsRFtc+oV+4=";
   };
 
   nativeBuildInputs = [
-    SDL SDL_gfx SDL_image SDL_ttf SDL_mixer libpng cairo libimagequant librsvg
-    gettext libpaper fribidi pkg-config gperf imagemagick
+    SDL2 SDL2_gfx SDL2_image SDL2_ttf SDL2_mixer SDL2_Pango libpng cairo
+    libimagequant librsvg gettext libpaper fribidi pkg-config gperf
+    imagemagick pango freetype
   ];
   hardeningDisable = [ "format" ];
   makeFlags = [ "GPERF=${gperf}/bin/gperf"
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./tuxpaint-completion.diff ];
   postPatch = ''
-    grep -Zlr include.*SDL . | xargs -0 sed -i -e 's,"SDL,"SDL/SDL,'
+    grep -Zlr include.*SDL . | xargs -0 sed -i -E -e 's,"(SDL2?_?[a-zA-Z]*.h),"SDL2/\1,' -e 's,SDL2/SDL2_Pango.h,SDL2_Pango.h,'
   '';
 
   # stamps
