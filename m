From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] octave: Use latest sundials
Date: Thu, 10 Dec 2020 19:38:30 +0000
Message-ID: <106586.patch.865f8ae377a5@nixpkgs.nixlore.dev>
In-Reply-To: <106586@nixpkgs.nixlore.dev>
References: <106586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106586/commits/865f8ae377a550b4059f1ddf7432befef96d7f99
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 526497696409..67fca52dad51 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -43,7 +43,7 @@
 , jdk ? null
 , python ? null
 , overridePlatforms ? null
-, sundials_2 ? null
+, sundials ? null
 # - Build Octave Qt GUI:
 , enableQt ? false
 , qtbase ? null
@@ -134,7 +134,7 @@ in mkDerivation rec {
   ++ stdenv.lib.optionals (glpk != null) [ glpk ]
   ++ stdenv.lib.optionals (suitesparse != null) [ suitesparse' ]
   ++ stdenv.lib.optionals (enableJava) [ jdk ]
-  ++ stdenv.lib.optionals (sundials_2 != null) [ sundials_2 ]
+  ++ stdenv.lib.optionals (sundials != null) [ sundials ]
   ++ stdenv.lib.optionals (gnuplot != null) [ gnuplot ]
   ++ stdenv.lib.optionals (python != null) [ python ]
   ++ stdenv.lib.optionals (!stdenv.isDarwin) [ libGL libGLU libX11 ]
@@ -152,7 +152,7 @@ in mkDerivation rec {
     fftwSinglePrec
     texinfo
   ]
-  ++ stdenv.lib.optionals (sundials_2 != null) [ sundials_2 ]
+  ++ stdenv.lib.optionals (sundials != null) [ sundials ]
   ++ stdenv.lib.optionals enableJIT [ llvm ]
   ++ stdenv.lib.optionals enableQt [
     qtscript
