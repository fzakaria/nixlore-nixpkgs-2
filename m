From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build jsonnet with cmake
Date: Wed, 07 Jun 2023 20:04:52 +0000
Message-ID: <236510.patch.9640ca232dde@nixpkgs.nixlore.dev>
In-Reply-To: <236510@nixpkgs.nixlore.dev>
References: <236510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236510/commits/9640ca232ddebb8e6baa3e2f0ecff64744ff4d3b
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current build doesn't install all necessary libraries to
use jsonnet from c/c++
---
 .../development/compilers/jsonnet/default.nix | 25 +++++++------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
index 20bde279be48..a4aec00711fb 100644
--- a/pkgs/development/compilers/jsonnet/default.nix
+++ b/pkgs/development/compilers/jsonnet/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, jekyll, fetchFromGitHub }:
+{ stdenv, lib, jekyll, cmake, fetchFromGitHub, gtest }:
 
 stdenv.mkDerivation rec {
   pname = "jsonnet";
@@ -12,28 +12,21 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-FtVJE9alEl56Uik+nCpJMV5DMVVmRCnE1xMAiWdK39Y=";
   };
 
-  nativeBuildInputs = [ jekyll ];
+  nativeBuildInputs = [ jekyll cmake ];
+  buildInputs = [ gtest ];
 
-  enableParallelBuilding = true;
+  cmakeFlags = ["-DBUILD_STATIC_LIBS=ON" "-DUSE_SYSTEM_GTEST=ON" ];
 
-  makeFlags = [
-    "jsonnet"
-    "jsonnetfmt"
-    "libjsonnet.so"
-  ];
+  enableParallelBuilding = true;
 
   # Upstream writes documentation in html, not in markdown/rst, so no
   # other output formats, sorry.
-  preBuild = ''
-    jekyll build --source ./doc --destination ./html
+  postBuild = ''
+    jekyll build --source ../doc --destination ./html
   '';
 
-  installPhase = ''
-    mkdir -p $out/bin $out/lib $out/include $out/share/doc/jsonnet
-    cp jsonnet $out/bin/
-    cp jsonnetfmt $out/bin/
-    cp libjsonnet*.so $out/lib/
-    cp -a include/*.h $out/include/
+  postInstall = ''
+    mkdir -p $out/share/doc/jsonnet
     cp -r ./html $out/share/doc/jsonnet
   '';
 
