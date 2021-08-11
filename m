From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.pymanopt: tests now use nose2 (from PR review)
Date: Wed, 11 Aug 2021 19:25:35 +0000
Message-ID: <133539.patch.8c01dd2ca07c@nixpkgs.nixlore.dev>
In-Reply-To: <133539@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539/commits/8c01dd2ca07caa1361265e86018aa25ed30ef0dd
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymanopt/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 5763c79a566d..8b1c4f2fd4cd 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -5,7 +5,6 @@
 , scipy
 , autograd
 , nose2
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -20,13 +19,14 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ numpy scipy ];
-  checkInputs = [ nose2 autograd pytestCheckHook ];
+  checkInputs = [ nose2 autograd ];
 
-  disabledTestPaths = [
-    "tests/test_problem.py"
-    "tests/test_tensorflow.py"
-    "tests/test_theano.py"
-  ];
+  checkPhase = ''
+    # nose2 doesn't properly support excludes
+    rm tests/test_{problem,tensorflow,theano}.py
+
+    nose2 tests -v
+  '';
 
   pythonImportsCheck = [ "pymanopt" ];
 
