From: =?utf-8?q?Niklas_B=C3=B6hm?= <mail@jnboehm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pytorch-pfn-extras: fix build error
Date: Thu, 07 Sep 2023 12:07:32 +0000
Message-ID: <253845.patch.34e9200faec4@nixpkgs.nixlore.dev>
In-Reply-To: <253845@nixpkgs.nixlore.dev>
References: <253845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253845/commits/34e9200faec455e4437d17fedc7196d2bfc57044
X-GitHub-Login: jnboehm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to mismatched dependency on the onnx version.  See
https://github.com/NixOS/nixpkgs/issues/252741
---
 .../python-modules/pytorch-pfn-extras/default.nix     | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 3bd169bc1af8..51defef57bdd 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy packaging torch typing-extensions ];
 
-  nativeCheckInputs = [ onnx pytestCheckHook torchvision ];
+  nativeCheckInputs = [ pytestCheckHook torchvision ];
 
   # ignore all pytest warnings
   preCheck = ''
@@ -42,6 +42,15 @@ buildPythonPackage rec {
     "tests/pytorch_pfn_extras_tests/onnx_tests/test_torchvision.py"
     "tests/pytorch_pfn_extras_tests/onnx_tests/utils.py"
 
+    # exclude all other onnx tests since the build currently fails with
+    # a mismatched version.
+    # See https://github.com/NixOS/nixpkgs/issues/252741
+    "tests/pytorch_pfn_extras_tests/onnx_tests/test_annotate.py"
+    "tests/pytorch_pfn_extras_tests/onnx_tests/test_as_output.py"
+    "tests/pytorch_pfn_extras_tests/onnx_tests/test_export_testcase.py"
+    "tests/pytorch_pfn_extras_tests/onnx_tests/test_load_model.py"
+    "tests/pytorch_pfn_extras_tests/runtime_tests/test_jit_runtime.py"
+
     # RuntimeError: No Op registered for Gradient with domain_version of 9
     "tests/pytorch_pfn_extras_tests/onnx_tests/test_grad.py"
 
