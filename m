From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: fix gpuCheck
Date: Sat, 12 Dec 2026 18:09:17 +0000
Message-ID: <601450.patch.2dd0d42c304f@nixpkgs.nixlore.dev>
In-Reply-To: <601450@nixpkgs.nixlore.dev>
References: <601450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601450/commits/2dd0d42c304f864450be7944fb4733c2ea7fa31e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-core/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index a567f4d2b557..75993c4db37a 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -151,6 +151,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     setuptools
   ];
 
+  # Don't collect the tests of the vendored CCCL submodule (third_party/cccl)
+  enabledTestPaths = [ "tests" ];
+
   disabledTests = [
     # Fail inside the sandbox:
     #   cuda.bindings.nvml.UnknownError: Unknown Error
@@ -180,6 +183,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     # AssertionError (tries to run an external python process that imports `cuda`)
     # ModuleNotFoundError: No module named 'cuda'
     "tests/test_rlcompleter_patch.py"
+
+    # Tests the build backend, which we don't need here
+    # ModuleNotFoundError: No module named 'distutils'
+    "tests/test_build_hooks.py"
   ];
 
   # Tests require a GPU
