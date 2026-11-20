From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.torch: find CUDA for JIT compilation without a toolkit prefix
Date: Fri, 20 Nov 2026 03:52:45 +0000
Message-ID: <590726.patch.cb4121e93eea@nixpkgs.nixlore.dev>
In-Reply-To: <590726@nixpkgs.nixlore.dev>
References: <590726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590726/commits/cb4121e93eeabb4c006056fd0b53ab5307c1c718
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch.utils.cpp_extension and Inductor's CUDA/CUTLASS backends assume a
single-prefix CUDA toolkit: CUDA_HOME is taken from the environment, from
`nvcc` on PATH, or /usr/local/cuda, and include/ and lib/ under it are
expected to hold every CUDA header and library. In Nixpkgs each CUDA
package has its own prefix, so building an extension or running a
CUTLASS-backed torch.compile fails unless the user assembles a toolkit
and points CUDA_HOME at it. Inductor's cutlass_dir also defaults to
../third_party/cutlass relative to the installed torch package, which
doesn't exist in our build.

nix-cuda-paths.patch makes the cuda_nvcc torch was built with the default
CUDA_HOME (and Inductor's fallback nvcc), and when that default is in use
adds the include and library directories of the CUDA packages JIT code
may use. A CUDA_HOME or CUDA_PATH set by the user still takes precedence
and is used as before. cutlass_dir defaults to a store path holding the
parts of torch's CUTLASS submodule Inductor reads (headers, tools/library,
tools/util and the cutlass_library, cutlass_cppgen and pycute Python
packages); TORCHINDUCTOR_CUTLASS_DIR still overrides it.

The library list is every CUDA package with a library JIT code may link;
the header list is that plus the header-only packages (CCCL, NVML,
cuda_profiler_api and, on CUDA 13, cuda_crt). cudart's lib/stubs is added
for `-lcuda` when Inductor can't find the driver's libcuda.so.1 through
ldconfig or LD_LIBRARY_PATH.

The substituted values are passthru.cudaJitPaths, which the patch reads
through finalAttrs, so a build that carries its own version of the patch
(for example on another torch commit) can reuse them, and cutlassDir
follows an overridden src.

This adds those headers and the CUTLASS subset to torch's runtime closure
when cudaSupport is enabled.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/torch/source/default.nix   |  56 +++++++++
 .../torch/source/nix-cuda-paths.patch         | 107 ++++++++++++++++++
 2 files changed, 163 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch/source/nix-cuda-paths.patch

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 5be80eed14f1..0d800e96a6af 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -7,6 +7,7 @@
   git-unroll,
   buildPythonPackage,
   python,
+  replaceVars,
   runCommand,
   writeShellScript,
   config,
@@ -135,6 +136,34 @@ let
 
   blasProvider = if nvplSupport then cudaPackages.nvpl_blas else blas.provider;
 
+  # Libraries that JIT-compiled CUDA code (torch.utils.cpp_extension, Inductor's CUDA/CUTLASS backends) may link.
+  # Each CUDA package has its own prefix, so nix-cuda-paths.patch passes their directories to nvcc.
+  cudaJitLibraryPackages =
+    with cudaPackages;
+    [
+      cuda_cudart
+      cuda_cupti
+      cuda_nvrtc
+      nvtx
+      libcublas
+      libcufft
+      libcurand
+      libcusolver
+      libcusparse
+    ]
+    ++ lib.optionals withCufile [ libcufile ]
+    ++ lib.optionals withCusparselt [ libcusparse_lt ]
+    ++ lib.optionals (cudaPackages ? cudnn) [ cudnn ];
+  # ... and the headers it may include: theirs, and those of header-only packages
+  cudaJitHeaderPackages =
+    cudaJitLibraryPackages
+    ++ (with cudaPackages; [
+      cccl
+      cuda_nvml_dev
+      cuda_profiler_api
+    ])
+    ++ lib.optionals cudaPackages.cuda_crt.meta.available [ cudaPackages.cuda_crt ];
+
   # Compiler and build tool used at runtime by torch.compile and torch.utils.cpp_extension
   cxx = lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++";
   ninjaExe = lib.getExe targetPackages.ninja;
@@ -346,6 +375,12 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
     ./nvtx3-hpp-path-fix.patch
 
+    # JIT compilation of CUDA code without a single-prefix CUDA toolkit: default CUDA_HOME and nvcc to the
+    # cuda_nvcc torch was built with instead of searching PATH and /usr/local/cuda, add the other CUDA packages'
+    # include and library directories when that default is used, and default Inductor's cutlass_dir to the
+    # CUTLASS torch was built with.
+    (replaceVars ./nix-cuda-paths.patch finalAttrs.passthru.cudaJitPaths)
+
     # Don't emit both `sm_103` and `sm_103f` gencode flags, which nvcc rejects:
     # https://github.com/pytorch/pytorch/pull/187006
     (fetchpatch {
@@ -888,6 +923,27 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       withCufile
       ;
     cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
+    # What nix-cuda-paths.patch substitutes: CUDA_HOME's default (cudaHome), the other CUDA packages' include and
+    # library directories (cudaIncludeDirs, cudaLibraryDirs) and Inductor's cutlass_dir (cutlassDir, from
+    # finalAttrs.src). For builds that carry their own version of the patch, e.g. on another torch commit.
+    cudaJitPaths = {
+      cudaHome = lib.getBin cudaPackages.cuda_nvcc;
+      cudaIncludeDirs = lib.makeSearchPathOutput "include" "include" cudaJitHeaderPackages;
+      cudaLibraryDirs = lib.concatStringsSep ":" [
+        (lib.makeLibraryPath cudaJitLibraryPackages)
+        # libcuda.so for -lcuda when the driver's libcuda.so.1 isn't found; the driver provides it at run time
+        (lib.makeSearchPathOutput "stubs" "lib/stubs" [ cudaPackages.cuda_cudart ])
+      ];
+      # Only what Inductor uses (torch/_inductor/codegen/cuda/compile_utils.py, codegen/cutlass/utils.py)
+      cutlassDir = runCommand "torch-${finalAttrs.version}-cutlass" { } ''
+        cutlass=${finalAttrs.src}/third_party/cutlass
+        mkdir -p "$out/tools/library" "$out/tools/util" "$out/python"
+        cp -r "$cutlass/include" "$cutlass/LICENSE.txt" "$out/"
+        cp -r "$cutlass/tools/library/include" "$cutlass/tools/library/src" "$out/tools/library/"
+        cp -r "$cutlass/tools/util/include" "$out/tools/util/"
+        cp -r "$cutlass/python/cutlass_library" "$cutlass/python/cutlass_cppgen" "$cutlass/python/pycute" "$out/python/"
+      '';
+    };
     # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
     inherit blasProvider;
     triton = _tritonEffective;
diff --git a/pkgs/development/python-modules/torch/source/nix-cuda-paths.patch b/pkgs/development/python-modules/torch/source/nix-cuda-paths.patch
new file mode 100644
index 000000000000..0816b8e48103
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/nix-cuda-paths.patch
@@ -0,0 +1,107 @@
+--- a/torch/_inductor/codegen/cuda/compile_utils.py
++++ b/torch/_inductor/codegen/cuda/compile_utils.py
+@@ -88,7 +88,10 @@
+         candidate := os.path.join(cuda_home, "bin/nvcc")
+     ):
+         return os.path.realpath(candidate)
+-    return "nvcc"
++    # Nixpkgs: fall back to the nvcc torch was built with
++    from torch.utils import cpp_extension
++
++    return os.path.join(cpp_extension.CUDA_HOME or "@cudaHome@", "bin", "nvcc")
+ 
+ 
+ @functools.lru_cache(None)
+@@ -400,6 +403,11 @@
+         dst_file = os.path.basename(dst_file)
+     else:
+         include_paths = _cutlass_include_paths()
++        # Nixpkgs: nvcc only knows its own headers and CCCL; add the other CUDA packages' headers
++        from torch.utils import cpp_extension
++
++        if cpp_extension.CUDA_HOME == cpp_extension._NIX_CUDA_HOME:
++            include_paths += cpp_extension._NIX_CUDA_INCLUDE_DIRS
+     cuda_lib_options = _cuda_lib_options()
+     nvcc_host_compiler_options = _nvcc_host_compiler_options()
+     nvcc_compiler_options = _nvcc_compiler_options()
+--- a/torch/_inductor/config.py
++++ b/torch/_inductor/config.py
+@@ -2816,10 +2816,8 @@
+     cutlass_dir = os.path.realpath(
+         os.environ.get(
+             "TORCHINDUCTOR_CUTLASS_DIR",
+-            os.path.join(
+-                os.path.dirname(torch.__file__),
+-                "../third_party/cutlass/",
+-            ),
++            # Nixpkgs: the CUTLASS torch was built with
++            "@cutlassDir@",
+         )
+     )
+ 
+--- a/torch/utils/cpp_extension.py
++++ b/torch/utils/cpp_extension.py
+@@ -157,28 +157,19 @@
+         return []
+     return [f'"{arg}"' if ' ' in arg else arg for arg in args]
+ 
++# Nixpkgs: each CUDA package has its own prefix. _NIX_CUDA_HOME has bin/nvcc; when CUDA_HOME is that default, the other
++# packages' include and library directories are added.
++_NIX_CUDA_HOME = "@cudaHome@"
++_NIX_CUDA_INCLUDE_DIRS = "@cudaIncludeDirs@".split(":")
++_NIX_CUDA_LIBRARY_DIRS = "@cudaLibraryDirs@".split(":")
++
+ def _find_cuda_home() -> str | None:
+     """Find the CUDA install path."""
+     # Guess #1
+     cuda_home = os.environ.get('CUDA_HOME') or os.environ.get('CUDA_PATH')
+     if cuda_home is None:
+-        # Guess #2
+-        nvcc_path = shutil.which("nvcc")
+-        if nvcc_path is not None:
+-            cuda_home = os.path.dirname(os.path.dirname(nvcc_path))
+-        else:
+-            # Guess #3
+-            if IS_WINDOWS:
+-                cuda_homes = glob.glob(
+-                    'C:/Program Files/NVIDIA GPU Computing Toolkit/CUDA/v*.*')
+-                if len(cuda_homes) == 0:
+-                    cuda_home = ''
+-                else:
+-                    cuda_home = cuda_homes[0]
+-            else:
+-                cuda_home = '/usr/local/cuda'
+-            if not os.path.exists(cuda_home):
+-                cuda_home = None
++        # Nixpkgs: the nvcc torch was built with, not whatever is on PATH
++        cuda_home = _NIX_CUDA_HOME
+     if cuda_home and not torch.cuda.is_available():
+         logger.warning("No CUDA runtime is found, using CUDA_HOME='%s'", cuda_home)
+     return cuda_home
+@@ -1806,6 +1797,8 @@
+         # but gcc doesn't like having /usr/include passed explicitly
+         if cuda_home_include != '/usr/include':
+             paths.append(cuda_home_include)
++        if CUDA_HOME == _NIX_CUDA_HOME:
++            paths.extend(_NIX_CUDA_INCLUDE_DIRS)
+ 
+         # Support CUDA_INC_PATH env variable supported by CMake files
+         if (cuda_inc_path := os.environ.get("CUDA_INC_PATH", None)) and \
+@@ -1861,6 +1854,8 @@
+                     lib_dir = 'lib'
+ 
+             paths.append(_join_cuda_home(lib_dir))
++            if CUDA_HOME == _NIX_CUDA_HOME:
++                paths.extend(_NIX_CUDA_LIBRARY_DIRS)
+             if CUDNN_HOME is not None:
+                 paths.append(os.path.join(CUDNN_HOME, lib_dir))
+     elif device_type == "xpu":
+@@ -2697,6 +2692,8 @@
+                 # Note that it's also possible both don't exist (see _find_cuda_home) - in that case we stay with "lib64"
+                 extra_lib_dir = "lib"
+             extra_ldflags.append(f'-L{_join_cuda_home(extra_lib_dir)}')
++            if CUDA_HOME == _NIX_CUDA_HOME:
++                extra_ldflags.extend(f'-L{path}' for path in _NIX_CUDA_LIBRARY_DIRS)
+             extra_ldflags.append('-lcudart')
+             if CUDNN_HOME is not None:
+                 extra_ldflags.append(f'-L{os.path.join(CUDNN_HOME, "lib64")}')
