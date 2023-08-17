From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] eukleides: remove obsolete texlive attributes
Date: Thu, 17 Aug 2023 19:55:18 +0000
Message-ID: <249803.patch.3cd87d0303b0@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/3cd87d0303b03c0de84975da9de18abb1aaa8897
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/eukleides/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
index f682a57ec951..07c82bc24362 100644
--- a/pkgs/applications/science/math/eukleides/default.nix
+++ b/pkgs/applications/science/math/eukleides/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, bison, flex, makeWrapper, texinfo4, getopt, readline, texlive }:
 
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation rec {
   pname = "eukleides";
   version = "1.5.4";
 
@@ -49,12 +49,8 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   outputs = [ "out" "doc" "tex" ];
 
-  passthru = {
-    tlType = "run";
-    # packages needed by euktoeps, euktopdf and eukleides.sty
-    tlDeps = with texlive; [ collection-pstricks epstopdf iftex moreverb ];
-    pkgs = [ finalAttrs.finalPackage.tex ];
-  };
+  # packages needed by euktoeps, euktopdf and eukleides.sty
+  passthru.tlDeps = with texlive; [ collection-pstricks epstopdf iftex moreverb ];
 
   meta = {
     description = "Geometry Drawing Language";
@@ -72,4 +68,4 @@ stdenv.mkDerivation (finalAttrs: rec {
 
     platforms = lib.platforms.unix;
   };
-})
+}
