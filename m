From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cvc4: Migrate the configureFlags to cmakeFlags
Date: Fri, 09 Dec 2022 20:05:14 +0000
Message-ID: <205367.patch.b258300d6587@nixpkgs.nixlore.dev>
In-Reply-To: <205367@nixpkgs.nixlore.dev>
References: <205367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205367/commits/b258300d65878a6c24d2e895084a4de47859c4f1
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is build with CMake but has still configureFlags. They are
not considered during build. Migrate them to cmakeFlags.
---
 pkgs/applications/science/logic/cvc4/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index 873c3ca57c0c..0951ccc17f7c 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -16,12 +16,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config cmake ];
   buildInputs = [ gmp git python3.pkgs.toml readline swig libantlr3c antlr3_4 boost jdk python3 ]
     ++ lib.optionals (!stdenv.isDarwin) [ cln ];
-  configureFlags = [
-    "--enable-language-bindings=c,c++,java"
-    "--enable-gpl"
-    "--with-readline"
-    "--with-boost=${boost.dev}"
-  ] ++ lib.optionals (!stdenv.isDarwin) [ "--with-cln" ];
 
   prePatch = ''
     patch -p1 -i ${./minisat-fenv.patch} -d src/prop/minisat
@@ -33,6 +27,12 @@ stdenv.mkDerivation rec {
   '';
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Production"
+    "-DBUILD_SWIG_BINDINGS_JAVA=ON"
+    "-DBUILD_SWIG_BINDINGS_PYTHON=ON"
+    "-DENABLE_GPL=ON"
+    "-DUSE_READLINE=ON"
+  ] ++  lib.optionals (!stdenv.isDarwin) [
+    "-DUSE_CLN=ON"
   ];
 
   meta = with lib; {
