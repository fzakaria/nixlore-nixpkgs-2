From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] grap: list packages individually, fix cmakeFlags
Date: Tue, 23 Feb 2021 14:46:20 +0000
Message-ID: <114129.patch.c100a9d513f3@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/c100a9d513f3fa9ea7131992a4464947fa1ff4bf
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/grap/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 996397fb8bec..3037e3b5ee7f 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, pkgs, python3 }:
+{ lib, stdenv, fetchFromGitHub, boost, libseccomp, flex, python3Packages, swig4, bison,
+  cmake, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "grap";
@@ -11,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "1fkdi7adfffxg1k4h6r9i69i3wi93s44c1j4cvr69blxsfh0mcnc";
   };
 
-  nativeBuildInputs = with pkgs; [
+  nativeBuildInputs = [
     boost.all
     libseccomp
     flex
@@ -23,12 +24,10 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  configurePhase = ''
-    ls $src
-    mkdir build;
-    cd build;
-    cmake -DCMAKE_INSTALL_PREFIX=$prefix -DPYTHON_SITE_DIR=$out/${python3.sitePackages} ../src
-  '';
+  cmakeFlags = [
+    "-DPYTHON_SITE_DIR=$out/${python3.sitePackages}"
+    "../src"
+  ];
 
   postPatch = ''
     substituteInPlace src/tools/grap-match/CMakeLists.txt --replace "/usr/local/bin" "$out/bin"
