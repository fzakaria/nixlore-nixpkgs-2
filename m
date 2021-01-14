From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 06:17:56 +0000
Message-ID: <109339.patch.bca9aa192a06@nixpkgs.nixlore.dev>
In-Reply-To: <109339@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339/commits/bca9aa192a06c4054fc766505ef7964af091090f
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/katago/default.nix | 50 +++++++++++++++++------------------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 9499d47c42f3..283aa70f8d0d 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -1,43 +1,32 @@
 { stdenv
 , gcc8Stdenv
-, lib
-, libzip
 , boost
 , cmake
-, makeWrapper
+, cudatoolkit
+, cudnn
+, eigen
 , fetchFromGitHub
 , fetchpatch
-, cudnn ? null
-, cudatoolkit ? null
-, mesa ? null
-, opencl-headers ? null
-, ocl-icd ? null
-, gperftools ? null
-, eigen ? null
+, gperftools
+, lib
+, libzip
+, makeWrapper
+, mesa
+, ocl-icd
+, opencl-headers
+, openssl
+, writeShellScriptBin
 , enableAVX2 ? stdenv.hostPlatform.avx2Support
 , enableBigBoards ? false
 , enableCuda ? false
+, enableContrib ? false
 , enableGPU ? true
 , enableTcmalloc ? true
 }:
 
 assert !enableGPU -> (
-  eigen != null &&
   !enableCuda);
 
-assert enableCuda -> (
-  mesa != null &&
-  cudatoolkit != null &&
-  cudnn != null);
-
-assert !enableCuda -> (
-  !enableGPU || (
-    opencl-headers != null &&
-    ocl-icd != null));
-
-assert enableTcmalloc -> (
-  gperftools != null);
-
 let
   env = if enableCuda
     then gcc8Stdenv
@@ -45,15 +34,18 @@ let
 
 in env.mkDerivation rec {
   pname = "katago";
-  version = "1.6.1";
+  version = "1.8.0";
+  githash = "8ffda1fe05c69c67342365013b11225d443445e8";
 
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
     rev = "v${version}";
-    sha256 = "030ff9prnvpadgcb4x4hx6b6ggg10bwqcj8vd8nwrdz9sjq67yf7";
+    sha256 = "18r75xjj6vv2gbl92k9aa5bd0cxf09zl1vxlji148y0xbvgv6p8c";
   };
 
+  fakegit = writeShellScriptBin "git" "echo ${githash}";
+
   nativeBuildInputs = [
     cmake
     makeWrapper
@@ -70,6 +62,8 @@ in env.mkDerivation rec {
   ] ++ lib.optionals (enableGPU && !enableCuda) [
     opencl-headers
     ocl-icd
+  ] ++ lib.optionals enableContrib [
+    openssl
   ] ++ lib.optionals enableTcmalloc [
     gperftools
   ];
@@ -84,6 +78,10 @@ in env.mkDerivation rec {
     "-DUSE_BACKEND=CUDA"
   ] ++ lib.optionals (enableGPU && !enableCuda) [
     "-DUSE_BACKEND=OPENCL"
+  ] ++ lib.optionals enableContrib [
+    "-DBUILD_DISTRIBUTED=1"
+    "-DNO_GIT_REVISION=OFF"
+    "-DGIT_EXECUTABLE=${fakegit}/bin/git"
   ] ++ lib.optionals enableTcmalloc [
     "-DUSE_TCMALLOC=ON"
   ] ++ lib.optionals enableBigBoards [
