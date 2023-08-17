From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] sagetex: remove obsolete texlive attributes
Date: Thu, 17 Aug 2023 19:55:22 +0000
Message-ID: <249803.patch.4e99de955c67@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/4e99de955c679d05a0dc35b905d157e4ab9fc26d
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/sagetex/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
index 0f22158e3eb5..5f0368dfcc12 100644
--- a/pkgs/misc/sagetex/default.nix
+++ b/pkgs/misc/sagetex/default.nix
@@ -1,10 +1,11 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, writeScript
 , texlive
 }:
 
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation rec {
   pname = "sagetex";
   version = "3.6.1";
 
@@ -15,6 +16,15 @@ stdenv.mkDerivation (finalAttrs: rec {
     sha256 = "sha256-OfhbXHbGI+DaDHqZCOGiSHJPHjGuT7ZqSEjKweloW38=";
   };
 
+  outputs = [ "tex" ];
+
+  # multiple-outputs.sh fails when $out is not defined
+  nativeBuildInputs = [
+    (writeScript "force-tex-output.sh" ''
+      export out="$tex"
+    '')
+  ];
+
   buildInputs = [
     texlive.combined.scheme-basic
   ];
@@ -24,16 +34,11 @@ stdenv.mkDerivation (finalAttrs: rec {
   '';
 
   installPhase = ''
-    path="$out/tex/latex/sagetex"
+    path="$tex/tex/latex/sagetex"
     mkdir -p "$path"
     cp -va *.sty *.cfg *.def "$path/"
   '';
 
-  passthru = {
-    tlType = "run";
-    pkgs = [ finalAttrs.finalPackage ];
-  };
-
   meta = with lib; {
     description = "Embed code, results of computations, and plots from Sage into LaTeX documents";
     homepage = "https://github.com/sagemath/sagetex";
@@ -41,4 +46,4 @@ stdenv.mkDerivation (finalAttrs: rec {
     maintainers = with maintainers; [ alexnortung ];
     platforms = platforms.all;
   };
-})
+}
