From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] working R build
Date: Tue, 27 Dec 2022 19:19:02 +0000
Message-ID: <208004.patch.78810c6ca6c4@nixpkgs.nixlore.dev>
In-Reply-To: <208004@nixpkgs.nixlore.dev>
References: <208004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208004/commits/78810c6ca6c41089996dff851ea9e10bd910b5ef
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xgboost/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
index ec862f3899d8..29bd0a62a146 100644
--- a/pkgs/development/libraries/xgboost/default.nix
+++ b/pkgs/development/libraries/xgboost/default.nix
@@ -7,8 +7,10 @@
 , doCheck ? true
 , cudaSupport ? config.cudaSupport or false
 , ncclSupport ? false
+, rSupport ? config.rSupport or false
 , cudaPackages
 , llvmPackages
+, R
 }:
 
 assert ncclSupport -> cudaSupport;
@@ -31,6 +33,8 @@ stdenv.mkDerivation rec {
     llvmPackages.openmp
   ] ++ lib.optionals cudaSupport [
     cudaPackages.autoAddOpenGLRunpathHook
+  ] ++ lib.optionals rSupport [
+    R
   ];
 
   buildInputs = [ gtest ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
@@ -39,8 +43,10 @@ stdenv.mkDerivation rec {
   cmakeFlags = lib.optionals doCheck [ "-DGOOGLE_TEST=ON" ]
     ++ lib.optionals cudaSupport [ "-DUSE_CUDA=ON" "-DCUDA_HOST_COMPILER=${cudaPackages.cudatoolkit.cc}/bin/cc" ]
     ++ lib.optionals (cudaSupport && lib.versionAtLeast cudaPackages.cudatoolkit.version "11.4.0") [ "-DBUILD_WITH_CUDA_CUB=ON" ]
-    ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ];
+    ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
+    ++ lib.optionals rSupport [ "-DR_LIB=ON" ];
 
+  # tests are expected to fail if rSupport is enabled
   inherit doCheck;
 
   # By default, cmake build will run ctests with all checks enabled
@@ -57,8 +63,16 @@ stdenv.mkDerivation rec {
     cp -r ../include $out
     cp -r ../dmlc-core/include/dmlc $out/include
     cp -r ../rabit/include/rabit $out/include
+  ''
+  + lib.optionalString (!rSupport) ''
     install -Dm755 ../lib/${libname} $out/lib/${libname}
     install -Dm755 ../xgboost $out/bin/xgboost
+  ''
+  + lib.optionalString rSupport ''
+    mkdir $out/lib
+    cp ../lib/xgboost.so $out/lib/xgboost.so
+  ''
+  + ''
     runHook postInstall
   '';
 
