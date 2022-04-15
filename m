From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 15 Apr 2022 03:02:50 +0000
Message-ID: <168745.patch.3de958cac777@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/3de958cac777254b4e15d2cc3e9d3b61d2dbce46
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the redistributable cuda packages, instead of runfile-based
cudatoolkit
---
 pkgs/development/libraries/mpich/default.nix  |  5 +++
 .../libraries/science/math/magma/default.nix  |  5 ++-
 pkgs/development/libraries/ucx/default.nix    | 10 ++++-
 .../python-modules/pytorch/default.nix        | 37 ++++++++++++++-----
 4 files changed, 46 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 60e543c46296..ad480e134cd2 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation  rec {
     sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort
   '';
 
+  passthru = {
+    cudaSupport = ch4backend.cudaSupport or false;
+    cudaPackages = ch4backend.cudaPackages or { };
+  };
+
   meta = with lib; {
     description = "Implementation of the Message Passing Interface (MPI) standard";
 
diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
index 05d7d4fa1842..73a81cb19445 100644
--- a/pkgs/development/libraries/science/math/magma/default.nix
+++ b/pkgs/development/libraries/science/math/magma/default.nix
@@ -72,5 +72,8 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ tbenst ];
   };
 
-  passthru.cudatoolkit = cudatoolkit;
+  passthru = {
+    # TODO: leave just cudaPackages
+    inherit cudatoolkit cudaPackages;
+  };
 }
diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
index 0dc79d47dda7..96dad0e4b357 100644
--- a/pkgs/development/libraries/ucx/default.nix
+++ b/pkgs/development/libraries/ucx/default.nix
@@ -1,10 +1,13 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, doxygen
 , numactl, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin
 , enableCuda ? false
-, cudatoolkit
+, cudaPackages
 }:
 
 let
+  # TODO: use the redistributable cuda packages instead
+  inherit (cudaPackages) cudatoolkit;
+
   # Needed for configure to find all libraries
   cudatoolkit' = symlinkJoin {
     inherit (cudatoolkit) name meta;
@@ -43,6 +46,11 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    cudaSupport = enableCuda;
+    inherit cudaPackages;
+  };
+
   meta = with lib; {
     description = "Unified Communication X library";
     homepage = "http://www.openucx.org";
diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 810460a30ade..f4f0d9f56234 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -30,23 +30,42 @@
   isPy3k, pythonOlder }:
 
 let
-  inherit (cudaPackages) cudatoolkit cudnn nccl;
+  inherit (cudaPackages) cudnn nccl;
 in
 
 # assert that everything needed for cuda is present and that the correct cuda versions are used
-assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
+assert cudaSupport -> (let majorIs = cudaPackages.cudaMajorVersion;
                         in majorIs == "9" || majorIs == "10" || majorIs == "11");
 
 # confirm that cudatoolkits are sync'd across dependencies
-assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
-assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
+# TODO: verify it's OK to equality-compare cudaPackages (which are attrsets, scopes, or whatever)
+assert (MPISupport && cudaSupport) -> mpi.cudaPackages == cudaPackages;
+assert cudaSupport -> (magma.cudaPackages == cudaPackages);
 
 let
   setBool = v: if v then "1" else "0";
+
+  # cudatoolkit.cc is a passthru attribute
+  # that points at a compatible gcc version,
+  # we're not really using cudatoolkit;
+  # not sure we really need to hard-code gcc,
+  # but this is out of scope of current PR
+  # (which is: migrating pytorch to redist cuda)
+  inherit (cudaPackages.cudatoolkit) cc;
+
   cudatoolkit_joined = symlinkJoin {
-    name = "${cudatoolkit.name}-unsplit";
+    name = "cudatoolkit-root";
     # nccl is here purely for semantic grouping it could be moved to nativeBuildInputs
-    paths = [ cudatoolkit.out cudatoolkit.lib nccl.dev nccl.out ];
+    paths = with cudaPackages; [
+      cuda_nvcc
+      cuda_cudart
+      libcublas
+      libcufft
+      libcusolver
+      libcusparse
+      nccl.dev
+      nccl.out
+    ];
   };
 
   # Give an explicit list of supported architectures for the build, See:
@@ -105,7 +124,7 @@ let
   final_cudaArchList =
     if !cudaSupport || cudaArchList != null
     then cudaArchList
-    else cudaCapabilities."cuda${lib.versions.major cudatoolkit.version}";
+    else cudaCapabilities."cuda${cudaPackages.cudaMajorVersion}";
 
   # Normally libcuda.so.1 is provided at runtime by nvidia-x11 via
   # LD_LIBRARY_PATH=/run/opengl-driver/lib.  We only use the stub
@@ -113,7 +132,7 @@ let
   # to recompile pytorch on every update to nvidia-x11 or the kernel.
   cudaStub = linkFarm "cuda-stub" [{
     name = "libcuda.so.1";
-    path = "${cudatoolkit}/lib/stubs/libcuda.so";
+    path = "${cudaPackages.cuda_cudart}/lib/stubs/libcuda.so";
   }];
   cudaStubEnv = lib.optionalString cudaSupport
     "LD_LIBRARY_PATH=${cudaStub}\${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH ";
@@ -156,7 +175,7 @@ in buildPythonPackage rec {
 
   preConfigure = lib.optionalString cudaSupport ''
     export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" final_cudaArchList}"
-    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
+    export CC=${cc}/bin/gcc CXX=${cc}/bin/g++
   '' + lib.optionalString (cudaSupport && cudnn != null) ''
     export CUDNN_INCLUDE_DIR=${cudnn}/include
   '';
