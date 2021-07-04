From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] seexpr: 2.11 -> 3.0.1
Date: Sun, 04 Jul 2021 15:37:27 +0000
Message-ID: <129248.patch.205e17c60b74@nixpkgs.nixlore.dev>
In-Reply-To: <129248@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248/commits/205e17c60b74db768fcb8ad9ffba547eedd6b9a3
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/seexpr/default.nix | 23 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/seexpr/default.nix b/pkgs/development/compilers/seexpr/default.nix
index 7fc1fc7b1b6d..f1bb5f01bb53 100644
--- a/pkgs/development/compilers/seexpr/default.nix
+++ b/pkgs/development/compilers/seexpr/default.nix
@@ -1,22 +1,29 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libpng, zlib, qt4,
-bison, flex, libGLU, pythonPackages
+{ mkDerivation, lib, stdenv, fetchFromGitHub, cmake, libpng, zlib,
+bison, flex, libGLU, boost, python3
 }:
 
-stdenv.mkDerivation {
+mkDerivation rec {
   pname = "seexpr";
-  version = "2.11";
+  version = "3.0.1";
+
   src = fetchFromGitHub {
     owner  = "wdas";
     repo   = "SeExpr";
-    rev    = "v2.11";
-    sha256 = "0a44k56jf6dl36fwgg4zpc252wq5lf9cblg74mp73k82hxw439l4";
+    rev    = "v${version}";
+    sha256 = "0jdlaxkcm8s557vy17d6ykwcxa124qw2r84kc453w6y5pz4s1adg";
   };
 
+  cmakeFlags = [
+    "-DUSE_PYTHON=OFF" # doesn't work with either qt4 or qt5 at the moment
+  ];
+
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ libGLU libpng zlib qt4 pythonPackages.pyqt4 bison flex ];
+
+  buildInputs = [ libpng zlib boost bison flex ];
+
   meta = with lib; {
     description = "Embeddable expression evaluation engine from Disney Animation";
-    homepage = "https://www.disneyanimation.com/technology/seexpr.html";
+    homepage = "http://wdas.github.io/SeExpr/";
     maintainers = with maintainers; [ hodapp ];
     license = licenses.asl20;
     platforms = platforms.linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38969dc50f71..71825ced21b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8631,7 +8631,9 @@ in
 
   securefs = callPackage ../tools/filesystems/securefs { };
 
-  seexpr = callPackage ../development/compilers/seexpr { };
+  seexpr = libsForQt5.callPackage ../development/compilers/seexpr {
+    boost = boost17x.override { enablePython = true; python = python3; };
+  };
 
   setroot = callPackage  ../tools/X11/setroot { };
 
