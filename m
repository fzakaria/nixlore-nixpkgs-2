From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mlxtend: 0.19.0 -> 0.20.0
Date: Thu, 28 Jul 2022 05:35:09 +0000
Message-ID: <183223.patch.b30a3b8cd49b@nixpkgs.nixlore.dev>
In-Reply-To: <183223@nixpkgs.nixlore.dev>
References: <183223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183223/commits/b30a3b8cd49b84083209ff58a86c07b80240a3a7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlxtend/default.nix        | 39 +++++++++++++------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mlxtend/default.nix b/pkgs/development/python-modules/mlxtend/default.nix
index 05fc6b4bb59a..f8e091b0199b 100644
--- a/pkgs/development/python-modules/mlxtend/default.nix
+++ b/pkgs/development/python-modules/mlxtend/default.nix
@@ -9,27 +9,22 @@
 , pandas
 , matplotlib
 , joblib
+, tensorflow
+, keras
 }:
 
 buildPythonPackage rec {
   pname = "mlxtend";
-  version = "0.19.0";
+  version = "0.20.0";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "rasbt";
     repo = pname;
-    rev = version;
-    sha256 = "0qawzlzv4zf612n9n03fxnz6gxmzschq0ykh9dgv70l33ihmjbaw";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-ECDO3nc9IEgmZNdSA70BzOODOi0wnisI00F2Dxzdz+M=";
   };
 
-  checkInputs = [ pytestCheckHook ];
-  # image tests download files over the network
-  pytestFlagsArray = [ "-sv" "--ignore=mlxtend/image" ];
-  # Fixed in master, but failing in release version
-  # see: https://github.com/rasbt/mlxtend/pull/721
-  disabledTests = [ "test_variance_explained_ratio" ];
-
   propagatedBuildInputs = [
     scipy
     numpy
@@ -39,13 +34,33 @@ buildPythonPackage rec {
     joblib
   ];
 
+  checkInputs = [
+    keras
+    pytestCheckHook
+    tensorflow
+  ];
+
+  disabledTests = [
+    # ValueError: fill value must be 0 when converting to COO matrix
+    "test_sparsedataframe_notzero_column"
+  ];
+
+  disabledTestPaths = [
+    # import file mismatch:
+    # imported module 'mlxtend.evaluate.f_test' has this __file__ attribute:
+    #   /build/source/build/lib/mlxtend/evaluate/f_test.py
+    # which is not the same as the test file we want to collect:
+    #  /build/source/mlxtend/evaluate/f_test.py
+    "mlxtend/evaluate/f_test.py"
+  ];
+
+  pythonImportsCheck = [ "mlxtend" ];
+
   meta = with lib; {
     description = "A library of Python tools and extensions for data science";
     homepage = "https://github.com/rasbt/mlxtend";
     license= licenses.bsd3;
     maintainers = with maintainers; [ evax ];
     platforms = platforms.unix;
-    # incompatible with nixpkgs scikit-learn version
-    broken = true;
   };
 }
