From: "s.seidenath" <sebastian.seidenath@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] crawl: code formatting cleanup
Date: Mon, 24 Jul 2023 18:53:17 +0000
Message-ID: <245227.patch.4dcbf6cce1ed@nixpkgs.nixlore.dev>
In-Reply-To: <245227@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227/commits/4dcbf6cce1edd8fb64c075cdb169f62d208e8abb
X-GitHub-Login: FurstPlattner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/crawl/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index ccc797128139..22edd69cd5a9 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -22,8 +22,6 @@
 , tileMode ? false
 , enableSound ? tileMode
 , buildPackages
-
-  # MacOS / Darwin builds
 , darwin
 }:
 
@@ -54,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Still unstable with luajit
   buildInputs = [ lua5_1 ncurses sqlite zlib ]
     ++ (with python3.pkgs; [ pyyaml ])
-    ++ lib.optionals tileMode [ freetype libGL libGLU libpng SDL2 SDL2_image  ]
+    ++ lib.optionals tileMode [ freetype libGL libGLU libpng SDL2 SDL2_image ]
     ++ lib.optional enableSound SDL2_mixer
     ++ (lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks; [
@@ -92,11 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     make install-xdg-data ${builtins.concatStringsSep " " finalAttrs.makeFlags}
-    ${lib.optionalString tileMode ''
-      mv $out/bin/crawl $out/bin/crawl-tiles
-      sed -i 's/bin\/crawl/bin\/crawl-tiles/' \
-        $out/share/applications/org.develz.Crawl_tiles.desktop
-    ''}
+  '' + lib.optionalString tileMode ''
+    mv $out/bin/crawl $out/bin/crawl-tiles
+    sed -i 's/bin\/crawl/bin\/crawl-tiles/' \
+      $out/share/applications/org.develz.Crawl_tiles.desktop
   '';
 
   enableParallelBuilding = true;
