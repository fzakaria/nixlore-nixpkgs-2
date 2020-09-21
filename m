From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clifford: fix tests
Date: Mon, 21 Sep 2020 15:53:45 +0000
Message-ID: <98404.patch.ca8f381a1519@nixpkgs.nixlore.dev>
In-Reply-To: <98404@nixpkgs.nixlore.dev>
References: <98404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98404/commits/ca8f381a1519691b47e8c816c2cc2c60d29d0b79
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Tests failed using nose.
* Switched to pytest b/c that's what the official travis builds run.
* Disabled slow and/or flaky tests as needed.
* Changed patching from preConfigure to postPatch
---
 .../python-modules/clifford/default.nix       | 46 +++++++++++++------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index 99a2126ee986..5c349269cc65 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -1,14 +1,16 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
+, future
+, h5py
+, numba
 , numpy
 , scipy
 , sparse
-, numba
-, future
-, h5py
-, nose
-, isPy27
+, pytestCheckHook
+, pytest-benchmark
+, ipython
 }:
 
 buildPythonPackage rec {
@@ -22,26 +24,44 @@ buildPythonPackage rec {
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
+    pytest-benchmark
+    ipython
   ];
 
-  preConfigure = ''
+  postPatch = ''
     substituteInPlace setup.py \
       --replace "'numba==0.43'" "'numba'"
   '';
 
-  checkPhase = ''
-    nosetests
-  '';
+  pytestFlagsArray = [
+    "--pyargs clifford"
+    "--benchmark-skip"
+    "-m 'not veryslow'"
+  ];
+  disabledTests = [
+    # Slow tests, > 10 seconds
+    "test_iterative_model_match"
+    "test_estimate_rotor"
+    "test_estimate_motor"
+    "test_array_control"
+    "test_clustering"
+    "test_write_and_read"
+    "test_assign_objects_to_objects"
+    "test_general_logarithm_conformal"
+    # Flaky tests
+    "test_get_properties_of_sphere"
+    "test_get_midpoint_between_lines"
+  ];
 
   meta = with lib; {
     description = "Numerical Geometric Algebra Module";
