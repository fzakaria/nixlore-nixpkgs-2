From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuntimeError: PyTorch is not linked with support for X devices
Date: Wed, 28 Sep 2022 20:51:00 +0000
Message-ID: <192596.c1261450768@nixpkgs.nixlore.dev>
In-Reply-To: <192596@nixpkgs.nixlore.dev>
References: <192596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192596#issuecomment-1261450768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the following patch

```patch
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 672fcf75d33..90506a4af0a 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, buildPythonPackage, python,
   cudaSupport ? false, cudaPackages, magma,
+  openclSupport ? true, opencl-clhpp,
   mklDnnSupport ? true, useSystemNccl ? true,
   MPISupport ? false, mpi,
   buildDocs ? false,
@@ -172,6 +173,8 @@ in buildPythonPackage rec {
   USE_MKLDNN = setBool mklDnnSupport;
   USE_MKLDNN_CBLAS = setBool mklDnnSupport;
 
+  USE_OPENCL = setBool openclSupport;
+
   # Avoid using pybind11 from git submodule
   # Also avoids pytorch exporting the headers of pybind11
   USE_SYSTEM_BIND11 = true;
@@ -225,6 +228,7 @@ in buildPythonPackage rec {
 
   buildInputs = [ blas blas.provider pybind11 ]
     ++ lib.optionals cudaSupport [ cudnn magma nccl ]
+    ++ lib.optionals openclSupport [ opencl-clhpp ]
     ++ lib.optionals stdenv.isLinux [ numactl ]
     ++ lib.optionals stdenv.isDarwin [ CoreServices libobjc ];
``` 

```
python3.10-torch> INFOUSING OPENCL
python3.10-torch> -- Looking for CL_VERSION_3_0
python3.10-torch> -- Looking for CL_VERSION_3_0 - found
python3.10-torch> CMake Error at /nix/store/zvsq0y9ps31d79pfrhxa1bcsl9w07ahd-cmake-3.24.1/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
python3.10-torch>   Could NOT find OpenCL (missing: OpenCL_LIBRARY) (found version "3.0")
python3.10-torch> Call Stack (most recent call first):
python3.10-torch>   /nix/store/zvsq0y9ps31d79pfrhxa1bcsl9w07ahd-cmake-3.24.1/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
python3.10-torch>   /nix/store/zvsq0y9ps31d79pfrhxa1bcsl9w07ahd-cmake-3.24.1/share/cmake-3.24/Modules/FindOpenCL.cmake:163 (find_package_handle_standard_args)
python3.10-torch>   cmake/Dependencies.cmake:853 (find_package)
python3.10-torch>   CMakeLists.txt:696 (include)
python3.10-torch> 
python3.10-torch> 
python3.10-torch> -- Configuring incomplete, errors occurred!
python3.10-torch> See also "/build/source/build/CMakeFiles/CMakeOutput.log".
python3.10-torch> See also "/build/source/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/9z0xjzy5id3bs8camv2a4djb2d61gsxn-python3.10-torch-1.12.1.drv' failed with exit code 1;
