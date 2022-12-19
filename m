From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added options and inputs for fedml
Date: Mon, 19 Dec 2022 23:28:50 +0000
Message-ID: <206941.patch.1683846ce907@nixpkgs.nixlore.dev>
In-Reply-To: <206941@nixpkgs.nixlore.dev>
References: <206941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206941/commits/1683846ce90716f044f01c3e97e02491c70607d8
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xgboost/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
index f25323e87766..e976c1441f77 100644
--- a/pkgs/development/libraries/xgboost/default.nix
+++ b/pkgs/development/libraries/xgboost/default.nix
@@ -7,8 +7,12 @@
 , doCheck ? true
 , cudaSupport ? config.cudaSupport or false
 , ncclSupport ? false
+, fedmlSupport ? true
 , cudaPackages
 , llvmPackages
+, grpc
+, protobuf
+, openssl
 }:
 
 assert ncclSupport -> cudaSupport;
@@ -31,6 +35,8 @@ stdenv.mkDerivation rec {
     llvmPackages.openmp
   ] ++ lib.optionals cudaSupport [
     cudaPackages.autoAddOpenGLRunpathHook
+  ] ++ lib.optionals fedmlSupport [
+    grpc openssl protobuf
   ];
 
   buildInputs = [ gtest ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
@@ -39,7 +45,8 @@ stdenv.mkDerivation rec {
   cmakeFlags = lib.optionals doCheck [ "-DGOOGLE_TEST=ON" ]
     ++ lib.optionals cudaSupport [ "-DUSE_CUDA=ON" "-DCUDA_HOST_COMPILER=${cudaPackages.cudatoolkit.cc}/bin/cc" ]
     ++ lib.optionals (cudaSupport && lib.versionAtLeast cudaPackages.cudatoolkit.version "11.4.0") [ "-DBUILD_WITH_CUDA_CUB=ON" ]
-    ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ];
+    ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
+    ++ lib.optionals fedmlSupport [ "-DPLUGIN_FEDERATED=ON" ];
 
   inherit doCheck;
 
