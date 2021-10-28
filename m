From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gromacs: bool switches for MPI and CUDA
Date: Thu, 28 Oct 2021 11:55:13 +0000
Message-ID: <143361.patch.e4d824f4e323@nixpkgs.nixlore.dev>
In-Reply-To: <143361@nixpkgs.nixlore.dev>
References: <143361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143361/commits/e4d824f4e3238132162c0a1032770094ae4f59d0
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../molecular-dynamics/gromacs/default.nix     | 18 +++++++++---------
 pkgs/top-level/all-packages.nix                | 14 ++++----------
 2 files changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index b0feba4de3d1..6d7f4bf09092 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack,
+{ lib, stdenv, fetchurl, cmake, hwloc, fftw, perl, blas, lapack, mpi, cudatoolkit,
   singlePrec ? true,
-  mpi ? null,
-  cudatoolkit ? null,
+  enableMpi ? false,
+  enableCuda ? false,
   cpuAcceleration ? null
 }:
 
@@ -34,12 +34,12 @@ in stdenv.mkDerivation rec {
     hwloc
     blas
     lapack
-  ] ++ lib.lists.optional (mpi != null) mpi
-    ++ lib.lists.optional (cudatoolkit != null) cudatoolkit
+  ] ++ lib.lists.optional enableMpi mpi
+    ++ lib.lists.optional enableCuda cudatoolkit
   ;
 
-  propagatedBuildInputs = lib.lists.optional (mpi != null) mpi;
-  propagatedUserEnvPkgs = lib.lists.optional (mpi != null) mpi;
+  propagatedBuildInputs = lib.lists.optional enableMpi mpi;
+  propagatedUserEnvPkgs = lib.lists.optional enableMpi mpi;
 
   cmakeFlags = [
     "-DGMX_SIMD:STRING=${SIMD cpuAcceleration}"
@@ -53,7 +53,7 @@ in stdenv.mkDerivation rec {
       "-DGMX_DEFAULT_SUFFIX=OFF"
     ]
   ) ++ (
-    if (mpi != null)
+    if enableMpi
       then [
         "-DGMX_MPI:BOOL=TRUE"
         "-DGMX_THREAD_MPI:BOOL=FALSE"
@@ -61,7 +61,7 @@ in stdenv.mkDerivation rec {
      else [
        "-DGMX_MPI:BOOL=FALSE"
      ]
-  ) ++ lib.lists.optional (cudatoolkit != null) "-DGMX_GPU=CUDA";
+  ) ++ lib.lists.optional enableCuda "-DGMX_GPU=CUDA";
 
   meta = with lib; {
     homepage = "http://www.gromacs.org";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b889bf2b385..97b965de9c67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31197,37 +31197,31 @@ with pkgs;
 
   gromacs = callPackage ../applications/science/molecular-dynamics/gromacs {
     singlePrec = true;
-    mpi = null;
     fftw = fftwSinglePrec;
-    cudatoolkit = null;
   };
 
   gromacsMpi = lowPrio (gromacs.override {
     singlePrec = true;
-    mpi = mpi;
+    enableMpi = true;
     fftw = fftwSinglePrec;
-    cudatoolkit = null;
   });
 
   gromacsDouble = lowPrio (gromacs.override {
     singlePrec = false;
-    mpi = null;
     fftw = fftw;
-    cudatoolkit = null;
   });
 
   gromacsDoubleMpi = lowPrio (gromacs.override {
     singlePrec = false;
-    mpi = mpi;
+    enableMpi = true;
     fftw = fftw;
-    cudatoolkit = null;
   });
 
   gromacsCudaMpi = lowPrio (gromacs.override {
     singlePrec = true;
-    mpi = mpi;
+    enableMpi = true;
+    enableCuda = true;
     fftw = fftwSinglePrec;
-    cudatoolkit = cudatoolkit;
   });
 
   zegrapher = libsForQt5.callPackage ../applications/science/math/zegrapher { };
