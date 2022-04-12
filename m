From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] faiss: build with thrust from cuda_cccl
Date: Tue, 12 Apr 2022 14:49:54 +0000
Message-ID: <168380.patch.59013380135f@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380/commits/59013380135f1373a198b4eaf37782965d307258
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...instead of the separately built nvidia-thrust
---
 pkgs/development/libraries/science/math/faiss/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 48d22bf178ed..7ffd8f947e48 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -6,8 +6,9 @@
 , cmake
 , cudaPackages ? { }
 , cudaSupport ? config.cudaSupport or false
-, pythonSupport ? true
 , nvidia-thrust
+, useThrustSourceBuild ? true
+, pythonSupport ? true
 , pythonPackages
 , llvmPackages
 , boost
@@ -42,6 +43,10 @@ let
       libcublas
       libcurand
       cuda_nvprof # cuda_profiler_api.h
+    ] ++ lib.optionals useThrustSourceBuild [
+      nvidia-thrust
+    ] ++ lib.optionals (!useThrustSourceBuild) [
+      cuda_cccl
     ];
   };
 in
@@ -68,7 +73,6 @@ stdenv.mkDerivation {
     llvmPackages.openmp
   ] ++ lib.optionals cudaSupport [
     cudaJoined
-    nvidia-thrust
   ];
 
   propagatedBuildInputs = lib.optionals pythonSupport [
