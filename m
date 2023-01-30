From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/61] flashlight_0_3: distributedOption true
Date: Mon, 30 Jan 2023 10:02:08 +0000
Message-ID: <213532.patch.976e271a2613@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/976e271a261383c4ae467ad98a0653c421a1150b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/flashlight/0_3.nix          | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 122702bfce2a..b683a46b3848 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -12,22 +12,18 @@
 , mpi
 , cudaPackages
 , cudatoolkit
-, glog
-, gflags
 , dnnl
 #, gloo
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
-, ncclSupport ? false # GPU distributed training
 , mklSupport ? false # CPU backend
 , oneDNNSupport ? false # CPU backend
 #, glooSupport ? false # CPU distributed training
 , backendOption ? "CPU" # CUDA, CPU, OPENCL
-#, distributedOption ? false
+, distributedOption ? true # needed for wav2letter
 }:
 
 let
-  distributedOption = ncclSupport; # || glooSupport;
   # TODO validate backendOption: assert ...
 in
 
@@ -68,7 +64,7 @@ stdenv.mkDerivation rec {
     cudatoolkit
   ]) ++ (lib.optionals (backendOption == "GPU" && cudnnSupport) [
     cudaPackages.cudnn
-  ]) ++ (lib.optionals (backendOption == "GPU" && ncclSupport) [
+  ]) ++ (lib.optionals (backendOption == "GPU" && distributedOption) [
     cudaPackages.nccl
   ]) ++ (lib.optionals (backendOption == "CPU" && mklSupport) [
     mkl
@@ -76,7 +72,7 @@ stdenv.mkDerivation rec {
     dnnl
   ]) ++ (lib.optionals (backendOption == "CPU" && oneDNNSupport) [
     oneDNN
-  ])/* ++ (lib.optionals (backendOption == "CPU" && glooSupport) [
+  ])/* TODO? ++ (lib.optionals (backendOption == "CPU" && distributedOption) [
     gloo
   ])*/;
 
