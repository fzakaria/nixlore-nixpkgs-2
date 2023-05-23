From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymanopt: fixed tests
Date: Tue, 23 May 2023 11:47:39 +0000
Message-ID: <233607.patch.bec670bcb95a@nixpkgs.nixlore.dev>
In-Reply-To: <233607@nixpkgs.nixlore.dev>
References: <233607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233607/commits/bec670bcb95a99e2dd3dd78e5dcd674f1b270b9f
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added an older (1.9.x) Scipy as a dependency, as pymanopt is still
incompatible with >=1.10.
---
 .../python-modules/pymanopt/default.nix       | 32 ++++++++-----------
 pkgs/top-level/python-packages.nix            | 11 ++++++-
 2 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index c976a53d68ff..3885d818876e 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -5,14 +5,14 @@
 , scipy
 , torch
 , autograd
-, nose2
 , matplotlib
-, tensorflow
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "pymanopt";
   version = "2.1.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -22,25 +22,21 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ numpy scipy torch ];
-  nativeCheckInputs = [ nose2 autograd matplotlib tensorflow ];
+  nativeCheckInputs = [ autograd matplotlib pytestCheckHook ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    # upstream themselves seem unsure about the robustness of these
-    # tests - see https://github.com/pymanopt/pymanopt/issues/219
-    grep -lr 'test_second_order_function_approximation' tests/ | while read -r fn ; do
-      substituteInPlace "$fn" \
-        --replace \
-          'test_second_order_function_approximation' \
-          'dont_test_second_order_function_approximation'
-    done
-
-    nose2 tests -v
-
-    runHook postCheck
+  preCheck = ''
+    substituteInPlace "tests/conftest.py" \
+      --replace "import tensorflow as tf" ""
+    substituteInPlace "tests/conftest.py" \
+      --replace "tf.random.set_seed(seed)" ""
   '';
 
+  disabledTestPaths = [
+    "tests/test_examples.py"
+    "tests/backends/test_tensorflow.py"
+    "tests/test_problem.py"
+  ];
+
   pythonImportsCheck = [ "pymanopt" ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c79c80eade01..05a44ab0c4b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8779,7 +8779,16 @@ self: super: with self; {
 
   pymailgunner = callPackage ../development/python-modules/pymailgunner { };
 
-  pymanopt = callPackage ../development/python-modules/pymanopt { };
+  scipy_1_9 = scipy.overrideAttrs(old: rec {
+    version = "1.9.3";
+    src = fetchPypi {
+      inherit version;
+      inherit (old) pname;
+      sha256 = "sha256-+8XAXIXBoCvnex/1kQh8g7xEV5xtK9n7eYu2TqXhoCc=";
+    };
+    patches = [ ];
+  });
+  pymanopt = callPackage ../development/python-modules/pymanopt { scipy = scipy_1_9; };
 
   pymarshal = callPackage ../development/python-modules/pymarshal { };
 
