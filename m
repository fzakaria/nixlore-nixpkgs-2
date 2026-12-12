From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: fix gpuCheck
Date: Sat, 12 Dec 2026 18:09:17 +0000
Message-ID: <601450.patch.540a67e5bcb0@nixpkgs.nixlore.dev>
In-Reply-To: <601450@nixpkgs.nixlore.dev>
References: <601450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601450/commits/540a67e5bcb0e8bc798c5151ee78f7925a05bc38
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-core/default.nix      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index a567f4d2b557..4f8b2220ff78 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -138,6 +138,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
         --replace-fail \
           '[sys.executable, "-I", ' \
           '[sys.executable, '
+    ''
+    # Samples run from their own directory, outside of sourceRoot (hence read-only), and write their outputs there
+    + ''
+      chmod -R u+w ../samples
     '';
 
   nativeCheckInputs = [
@@ -151,6 +155,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     setuptools
   ];
 
+  # Don't collect the tests of the vendored CCCL submodule (third_party/cccl)
+  enabledTestPaths = [ "tests" ];
+
   disabledTests = [
     # Fail inside the sandbox:
     #   cuda.bindings.nvml.UnknownError: Unknown Error
@@ -172,6 +179,14 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     "test_wrapper_covers_all_binding_members"
     "test_clock_event_reasons"
 
+    # Inspect the sources, which are removed in preCheck:
+    #   FileNotFoundError: [Errno 2] No such file or directory: '/build/source/cuda_core/cuda/core/...'
+    "test_missing_table_entry_names_the_mismatch"
+    "test_null_baseline_entry_fails_the_fill_once_and_latches"
+
+    # Spawns an interpreter without PYTHONPATH: ModuleNotFoundError: No module named 'cuda'
+    "test_keyboard_interrupt_during_a_fill_reaches_the_user"
+
     # Assumes green context SM partitions of at least 8 on compute capability >= 9.0; GB10 (12.1) reports 2
     "test_arch_constraints_hopper_plus"
   ];
@@ -180,6 +195,15 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     # AssertionError (tries to run an external python process that imports `cuda`)
     # ModuleNotFoundError: No module named 'cuda'
     "tests/test_rlcompleter_patch.py"
+
+    # Check the consistency of the source tree, which is removed in preCheck, and spawn interpreters without
+    # PYTHONPATH (ModuleNotFoundError: No module named 'cuda')
+    "tests/test_bindings_floor.py"
+    "tests/test_rt_layout.py"
+
+    # Tests the build backend, which we don't need here
+    # ModuleNotFoundError: No module named 'distutils'
+    "tests/test_build_hooks.py"
   ];
 
   # Tests require a GPU
