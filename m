From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xformers: init at 0.0.20
Date: Sun, 28 May 2023 04:51:12 +0000
Message-ID: <234557.patch.8cd501c4a540@nixpkgs.nixlore.dev>
In-Reply-To: <234557@nixpkgs.nixlore.dev>
References: <234557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234557/commits/8cd501c4a540dad0177be06d7b062cf067ea015d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyre-extensions/default.nix               | 34 +++++++
 .../python-modules/xformers/default.nix       | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyre-extensions/default.nix
 create mode 100644 pkgs/development/python-modules/xformers/default.nix

diff --git a/pkgs/development/python-modules/pyre-extensions/default.nix b/pkgs/development/python-modules/pyre-extensions/default.nix
new file mode 100644
index 000000000000..3d084ec83864
--- /dev/null
+++ b/pkgs/development/python-modules/pyre-extensions/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  # propagateBuildInputs
+  typing-extensions,
+  typing-inspect,
+}: let
+  attrs = {
+    # NOTE: Kept in sync with xformers
+    pname = "pyre-extensions";
+    version = "0.0.29";
+
+    src = fetchPypi {
+      inherit (attrs) pname version;
+      hash = "sha256-QRNgBwbEcwahVtzJxAX01FjFBb5DJplXHjV+8g4tXXc=";
+    };
+
+    propagatedBuildInputs = [
+      typing-extensions
+      typing-inspect
+    ];
+
+    pythonImportsCheck = [(lib.strings.replaceStrings ["-"] ["_"] attrs.pname)];
+
+    meta = with lib; {
+      description = "Type system extensions for use with the pyre type checker";
+      homepage = "https://pyre-check.org";
+      license = licenses.mit;
+      maintainers = with maintainers; [connorbaker];
+    };
+  };
+in
+  buildPythonPackage attrs
diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
new file mode 100644
index 000000000000..8f7a14c91ceb
--- /dev/null
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -0,0 +1,94 @@
+{
+  buildPythonPackage,
+  config,
+  cudaPackages,
+  fetchFromGitHub,
+  lib,
+  symlinkJoin,
+  # nativeBuildInputs
+  git,
+  ninja,
+  which,
+  # propagatedBuildInputs
+  numpy,
+  pyre-extensions,
+  torch,
+}: let
+  cudaSupport = config.cudaSupport or false;
+
+  # Build-time dependencies
+  cuda-native-redist = symlinkJoin {
+    name = "cuda-native-redist-${cudaPackages.cudaVersion}";
+    paths = with cudaPackages; [
+      cuda_cccl #include <thrust/*>
+      cuda_cudart #include <cuda_runtime.h>
+      cuda_nvcc
+      libcublas #include <cublas_v2.h>
+      libcurand #include <curand_kernel.h>
+      libcusolver #include <cusolverDn.h>
+      libcusparse #include <cusparse.h>
+    ];
+  };
+
+  attrs = {
+    pname = "xformers";
+    version = "0.0.20";
+
+    src = fetchFromGitHub {
+      owner = "facebookresearch";
+      repo = attrs.pname;
+      rev = "v${attrs.version}";
+      fetchSubmodules = true;
+      leaveDotGit = true;
+      hash = "sha256-vNZ69KMID6NRtlUSFXxXcoTbY5qFZSD9pnsLnQ0Q6MQ=";
+    };
+
+    nativeBuildInputs = [
+      cuda-native-redist
+      git
+      ninja
+      which
+    ];
+
+    propagatedBuildInputs = [
+      numpy
+      pyre-extensions
+      torch
+    ];
+
+    postPatch = ''
+      substituteInPlace xformers/__init__.py \
+        --replace "_is_functorch_available: bool = False" "_is_functorch_available: bool = True"
+    '';
+
+    preBuild =
+      ''
+        export XFORMERS_BUILD_TYPE=Release
+      ''
+      + lib.strings.optionalString cudaSupport ''
+        export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" torch.cudaCapabilities}"
+        export CC="${cudaPackages.backendStdenv.cc}/bin/cc"
+        export CXX="${cudaPackages.backendStdenv.cc}/bin/c++"
+      '';
+
+    # Note: Tests require ragged_inference, which is in the experimental module and is not built
+    # by default.
+    doCheck = false;
+    pythonImportsCheck = [attrs.pname];
+
+    passthru = {
+      inherit cudaSupport cudaPackages;
+      cudaCapabilities = lib.lists.optionals cudaSupport torch.cudaCapabilities;
+    };
+
+    meta = with lib; {
+      description = "Hackable and optimized Transformers building blocks, supporting a composable construction";
+      homepage = "https://github.com/facebookresearch/xformers";
+      license = licenses.bsd3;
+      platforms = platforms.linux;
+      broken = cudaSupport != torch.cudaSupport;
+      maintainers = with maintainers; [connorbaker];
+    };
+  };
+in
+  buildPythonPackage attrs
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7a81ab193cd..752290aa8b61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7681,6 +7681,8 @@ self: super: with self; {
 
   pyrevolve = callPackage ../development/python-modules/pyrevolve { };
 
+  pyre-extensions = callPackage ../development/python-modules/pyre-extensions { };
+
   pyrfxtrx = callPackage ../development/python-modules/pyrfxtrx { };
 
   pyrogram = callPackage ../development/python-modules/pyrogram { };
@@ -13081,6 +13083,8 @@ self: super: with self; {
     inherit (pkgs) graphviz;
   };
 
+  xformers = callPackage ../development/python-modules/xformers { };
+
   xgboost = callPackage ../development/python-modules/xgboost {
     inherit (pkgs) xgboost;
   };
