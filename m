From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/61] flashlight_0_3: fix deps, use CPU backend by default
Date: Mon, 30 Jan 2023 10:02:05 +0000
Message-ID: <213532.patch.b8ab7fa4bbbf@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/b8ab7fa4bbbfc0a73fb1ce5d7c19345ef30ee551
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/flashlight/0_3.nix | 59 +++++++++++++++----
 1 file changed, 46 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 26498ee6b2e4..122702bfce2a 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -5,29 +5,40 @@
 , pkg-config
 , googletest
 , cereal
+, stb
 , arrayfire
 , oneDNN
 , mkl
 , mpi
+, cudaPackages
 , cudatoolkit
-, opencl ? null # optional opencl backend. opencl requires special hardware
+, glog
+, gflags
+, dnnl
+#, gloo
+, cudaSupport ? false # GPU backend
+, cudnnSupport ? false # GPU backend
+, ncclSupport ? false # GPU distributed training
+, mklSupport ? false # CPU backend
+, oneDNNSupport ? false # CPU backend
+#, glooSupport ? false # CPU distributed training
+, backendOption ? "CPU" # CUDA, CPU, OPENCL
+#, distributedOption ? false
 }:
 
+let
+  distributedOption = ncclSupport; # || glooSupport;
+  # TODO validate backendOption: assert ...
+in
+
 stdenv.mkDerivation rec {
   pname = "flashlight";
-  /*
-  /nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: ../../../libflashlight.a(ArrayFireTensor.cpp.o): in function
-  `fl::ArrayFireTensor::ArrayFireTensor(af::array&&, unsigned int)':
-  ArrayFireTensor.cpp:(.text+0x1943): undefined reference to `af::array::array(af::array&&)'
-  */
-  #version = "0.4.0";
   version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "flashlight";
     repo = "flashlight";
     rev = "v${version}";
-    #sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8="; # 0.4.0
     sha256 = "sha256-wyMvpL9M7jv2B3K3NYGkgEM31nAPLdT7O955Xf8V3mI=";
   };
 
@@ -35,17 +46,39 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
+  cmakeFlags = [
+    ("-DFL_BACKEND=" + backendOption)
+    # distributed training
+    ("-DFL_BUILD_DISTRIBUTED=" + (if distributedOption then "ON" else "OFF"))
+    # offline build
+    "-DFL_BUILD_STANDALONE=OFF"
+  ];
+
   buildInputs = [
     pkg-config
     googletest
     cereal
+    stb # https://github.com/nothings/stb
     arrayfire
-    oneDNN
-    mkl
     mpi
+    #glog # app: all
+    #gflags # app: all
+    #libsndfile # app: asr (wav2letter)
+  ] ++ (lib.optionals (backendOption == "GPU" && cudaSupport) [
     cudatoolkit
-    opencl
-  ];
+  ]) ++ (lib.optionals (backendOption == "GPU" && cudnnSupport) [
+    cudaPackages.cudnn
+  ]) ++ (lib.optionals (backendOption == "GPU" && ncclSupport) [
+    cudaPackages.nccl
+  ]) ++ (lib.optionals (backendOption == "CPU" && mklSupport) [
+    mkl
+  ]) ++ (lib.optionals (backendOption == "CPU") [
+    dnnl
+  ]) ++ (lib.optionals (backendOption == "CPU" && oneDNNSupport) [
+    oneDNN
+  ])/* ++ (lib.optionals (backendOption == "CPU" && glooSupport) [
+    gloo
+  ])*/;
 
   # workaround for https://github.com/NixOS/nixpkgs/issues/213585
   # cmake would replace "/opt" with "/var/empty" in
@@ -55,7 +88,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://github.com/flashlight/wav2letter";
+    homepage = "https://github.com/flashlight/flashlight/tree/0.3";
     description = "A C++ standalone library for machine learning";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ milahu ];
