From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvs: add CUDA support
Date: Wed, 20 Sep 2023 09:44:09 +0000
Message-ID: <256284.patch.77f607340424@nixpkgs.nixlore.dev>
In-Reply-To: <256284@nixpkgs.nixlore.dev>
References: <256284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256284/commits/77f6073404249c45748b46062d6a7245cb39d69d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/openmvs/default.nix          | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 35f46f7a4552..81c5ce6a7f65 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -18,6 +18,10 @@
 , stdenv
 , vcg
 , zstd
+, config
+, cudaSupport ? config.cudaSupport
+, cudatoolkit
+, addOpenGLRunpath
 }:
 
 let
@@ -38,7 +42,11 @@ stdenv.mkDerivation rec {
   };
 
   # SSE is enabled by default
-  cmakeFlags = lib.optional (!stdenv.isx86_64) "-DOpenMVS_USE_SSE=OFF";
+  cmakeFlags = lib.optionals (!stdenv.isx86_64) [
+    "-DOpenMVS_USE_SSE=OFF"
+  ] ++ lib.optionals cudaSupport [
+    "-DCMAKE_LIBRARY_PATH=${cudatoolkit}/lib/stubs"
+  ];
 
   buildInputs = [
     boostWithZstd
@@ -55,9 +63,13 @@ stdenv.mkDerivation rec {
     opencv
     openmp
     vcg
+  ] ++ lib.optionals cudaSupport [
+    cudatoolkit
   ];
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config ] ++ lib.optionals cudaSupport [
+    addOpenGLRunpath
+  ];
 
   postInstall = ''
     mv $out/bin/OpenMVS/* $out/bin
@@ -65,7 +77,12 @@ stdenv.mkDerivation rec {
     rm $out/bin/Tests
   '';
 
-  doCheck = true;
+  postFixup = lib.optionalString cudaSupport ''
+    addOpenGLRunpath $out/bin/*
+  '';
+
+  # We can't run the tests because they require the opengl run path to be available
+  doCheck = !cudaSupport;
   checkPhase = ''
     runHook preCheck
     ctest
