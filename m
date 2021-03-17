From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft_gsl: 2.1.0 -> 3.1.0
Date: Wed, 17 Mar 2021 12:15:01 +0000
Message-ID: <116617.patch.a0bc224b1d24@nixpkgs.nixlore.dev>
In-Reply-To: <116617@nixpkgs.nixlore.dev>
References: <116617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116617/commits/a0bc224b1d2416c32a1c11dd132181301a067b07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/microsoft_gsl/default.nix       | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/microsoft_gsl/default.nix b/pkgs/development/libraries/microsoft_gsl/default.nix
index af1c1c91a94f..659767e5fd28 100644
--- a/pkgs/development/libraries/microsoft_gsl/default.nix
+++ b/pkgs/development/libraries/microsoft_gsl/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, catch, cmake
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, gtest
+, pkg-config
 }:
 
 let
@@ -6,27 +12,28 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "microsoft_gsl";
-  version = "2.1.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "GSL";
     rev = "v${version}";
-    sha256 = "09f08lxqm00152bx9yrizlgabzpzxlpbv06h00z4w78yxywgxlgx";
+    sha256 = "0gbvr48f03830g3154bjhw92b8ggmg6wwh5xyb8nppk9v6w752l0";
   };
 
-  # build phase just runs the unit tests, so skip it if
-  # we're doing a cross build
-  nativeBuildInputs = [ catch cmake ];
-  buildPhase = if nativeBuild then "make" else "true";
+  patches = [
+    (fetchpatch {
+      name = "search-gtest-via-pkg-config.patch";
+      url = "https://github.com/microsoft/GSL/commit/9355982fc5b64727c6506109f60cad25d272b18f.patch";
+      sha256 = "1rhvrazrnjjydjy0gkabdj7x6616gymhmbyq3118s5nmp7rld70w";
+    })
+  ];
 
-  # https://github.com/microsoft/GSL/issues/806
-  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-Wno-catch-value" ];
+  nativeBuildInputs = [ cmake gtest pkg-config ];
 
-  installPhase = ''
-    mkdir -p $out/include
-    mv ../include/ $out/
-  '';
+  # build phase just runs the unit tests, so skip it if
+  # we're doing a cross build
+  dontBuild = !nativeBuild;
 
   meta = with lib; {
     description = "C++ Core Guideline support library";
@@ -38,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/Microsoft/GSL";
     license     = licenses.mit;
     platforms   = platforms.all;
-    maintainers = with maintainers; [ thoughtpolice xwvvvvwx yuriaisaka ];
+    maintainers = with maintainers; [ dotlambda thoughtpolice xwvvvvwx yuriaisaka ];
   };
 }
