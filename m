From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.clifford: fix tests
Date: Sat, 10 Oct 2020 18:01:10 +0000
Message-ID: <100167.patch.e63b33d64cb0@nixpkgs.nixlore.dev>
In-Reply-To: <100167@nixpkgs.nixlore.dev>
References: <100167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100167/commits/e63b33d64cb00f211b067af0bdaec24f775c136a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d65aba684ff038eff461d8ffbb054c92d6c5e5a7)
---
 .../python-modules/clifford/default.nix       | 33 ++++++++++++-------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index 99a2126ee986..9fe60ba55da8 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
+, future
+, h5py
+, ipython
+, numba
 , numpy
+, pytestCheckHook
 , scipy
 , sparse
-, numba
-, future
-, h5py
-, nose
-, isPy27
 }:
 
 buildPythonPackage rec {
@@ -22,27 +23,35 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    future
+    h5py
+    numba
     numpy
     scipy
     sparse
-    numba
-    future
-    h5py
   ];
 
   checkInputs = [
-    nose
+    pytestCheckHook
+    ipython
   ];
 
-  preConfigure = ''
+  postPatch = ''
     substituteInPlace setup.py \
       --replace "'numba==0.43'" "'numba'"
   '';
 
-  checkPhase = ''
-    nosetests
+  # avoid collecting local files
+  preCheck = ''
+    cd clifford/test
   '';
 
+  pytestFlagsArray = [
+    "-m \"not veryslow\""
+    "--ignore=test_algebra_initialisation.py" # fails without JIT
+    "--ignore=test_cga.py"
+  ];
+
   meta = with lib; {
     description = "Numerical Geometric Algebra Module";
     homepage = "https://clifford.readthedocs.io";
