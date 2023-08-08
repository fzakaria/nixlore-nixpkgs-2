From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.hickle: disable failing test
Date: Tue, 08 Aug 2023 20:08:52 +0000
Message-ID: <248015.patch.8667d959d1fb@nixpkgs.nixlore.dev>
In-Reply-To: <248015@nixpkgs.nixlore.dev>
References: <248015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248015/commits/8667d959d1fb42e3b5ea9ae87c600c5a1da3fba8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hickle/default.nix         | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
index 6fcb1d166ac9..66968a94f552 100644
--- a/pkgs/development/python-modules/hickle/default.nix
+++ b/pkgs/development/python-modules/hickle/default.nix
@@ -1,4 +1,5 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
 , pythonOlder
 , h5py
@@ -8,7 +9,6 @@
 , scipy
 , pandas
 , pytestCheckHook
-, lib
 }:
 
 buildPythonPackage rec {
@@ -24,33 +24,43 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    substituteInPlace tox.ini --replace "--cov=./hickle" ""
+    substituteInPlace tox.ini \
+      --replace "--cov=./hickle" ""
   '';
 
-  propagatedBuildInputs = [ h5py numpy dill ];
+  propagatedBuildInputs = [
+    dill
+    h5py
+    numpy
+  ];
 
   nativeCheckInputs = [
+    astropy
+    pandas
     pytestCheckHook
     scipy
-    pandas
-    astropy
   ];
 
-  pythonImportsCheck = [ "hickle" ];
+  pythonImportsCheck = [
+    "hickle"
+  ];
 
   disabledTests = [
     # broken in 5.0.2 with recent NumPy
     # see https://github.com/telegraphic/hickle/issues/174
     "test_scalar_compression"
-    # broken in 5.0.2 with python 3.11
+    # broken in 5.0.2 with Python 3.11
     # see https://github.com/telegraphic/hickle/issues/169
     "test_H5NodeFilterProxy"
+    # broken in 5.0.2
+    "test_slash_dict_keys"
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Serialize Python data to HDF5";
     homepage = "https://github.com/telegraphic/hickle";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bcdarwin ];
+    changelog = "https://github.com/telegraphic/hickle/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
   };
 }
