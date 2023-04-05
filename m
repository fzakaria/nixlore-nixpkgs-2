From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.openai-triton: make cudaSupport optional (rocm be unfree)
Date: Wed, 05 Apr 2023 23:07:44 +0000
Message-ID: <224898.patch.2bae0a31b992@nixpkgs.nixlore.dev>
In-Reply-To: <224898@nixpkgs.nixlore.dev>
References: <224898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224898/commits/2bae0a31b9928a8a17013399ffebe228f9fef587
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai-triton/default.nix  | 34 +++++++++++++------
 .../python-modules/torch/default.nix          |  1 +
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index 53c4f04491e5..429b6f324448 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -5,7 +5,9 @@
 , fetchFromGitHub
 , addOpenGLRunpath
 , cmake
+, config
 , cudaPackages ? { }
+, cudaSupport ? config.cudaSupport or false
 , llvmPackages
 , pybind11
 , gtest
@@ -128,9 +130,9 @@ buildPythonPackage {
     let
       # Bash was getting weird without linting,
       # but basically upstream contains [cc, ..., "-lcuda", ...]
-      # and we replace it with [..., "-lcuda", "-L/run/opengl-driver/lib", "-L$stubs", ...]
+      # and we replace it with [..., "-L/run/opengl-driver/lib", "-L$stubs", "-lcuda", ...]
       old = [ "-lcuda" ];
-      new = [ "-lcuda" "-L${addOpenGLRunpath.driverLink}" "-L${cuda_cudart}/lib/stubs/" ];
+      new = [ "-L${addOpenGLRunpath.driverLink}" ] ++ lib.optionals cudaSupport [ "-L${cuda_cudart}/lib/stubs/" "-lcuda" ];
 
       quote = x: ''"${x}"'';
       oldStr = lib.concatMapStringsSep ", " quote old;
@@ -142,7 +144,7 @@ buildPythonPackage {
     ''
   )
   # Triton seems to be looking up cuda.h
-  + ''
+  + lib.optionalString cudaSupport ''
     sed -i 's|cu_include_dir = os.path.join.*$|cu_include_dir = "${cuda_cudart}/include"|' python/triton/compiler.py
   '';
 
@@ -174,11 +176,7 @@ buildPythonPackage {
     filelock
   ];
 
-  # Avoid GLIBCXX mismatch with other cuda-enabled python packages
   preConfigure = ''
-    export CC="${backendStdenv.cc}/bin/cc";
-    export CXX="${backendStdenv.cc}/bin/c++";
-
     # Upstream's setup.py tries to write cache somewhere in ~/
     export HOME=$TMPDIR
 
@@ -193,7 +191,16 @@ buildPythonPackage {
     # Work around download_and_copy_ptxas()
     dst_cuda="$PWD/triton/third_party/cuda/bin"
     mkdir -p "$dst_cuda"
-    ln -s "${ptxas}" "$dst_cuda/"
+  ''
+  + lib.optionalString (!cudaSupport) ''
+    touch $dst_cuda/ptxas
+  ''
+  + lib.optionalString cudaSupport ''
+    ln -s "${ptxas}" "$dst_cuda/ptxas"
+
+    # Avoid GLIBCXX mismatch with other cuda-enabled python packages
+    export CC="${backendStdenv.cc}/bin/cc";
+    export CXX="${backendStdenv.cc}/bin/c++";
   '';
 
   # CMake is run by setup.py instead
@@ -209,6 +216,7 @@ buildPythonPackage {
     # Setuptools (?) strips runpath and +x flags. Let's just restore the symlink
     ''
       rm -f ${ptxasDestination}
+    '' + lib.optionalString cudaSupport ''
       ln -s ${ptxas} ${ptxasDestination}
     '';
 
@@ -230,9 +238,13 @@ buildPythonPackage {
     # "triton.language"
   ];
 
-  # Ultimately, torch is our test suite:
-  passthru.tests = {
-    inherit torchWithRocm;
+  passthru = {
+    inherit cudaSupport;
+
+    # Ultimately, torch is our test suite:
+    tests = {
+      inherit torchWithRocm;
+    };
   };
 
   pythonRemoveDeps = [
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index d9cf4e5760d8..ce0b23dd6a07 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -56,6 +56,7 @@ let
 in
 
 assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");
+assert cudaSupport -> openai-triton.cudaSupport;
 
 # confirm that cudatoolkits are sync'd across dependencies
 assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
