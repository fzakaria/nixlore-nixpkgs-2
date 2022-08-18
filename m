From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sumo: 2.3.2 -> 2.3.3
Date: Thu, 18 Aug 2022 11:16:11 +0000
Message-ID: <187265.patch.0c39386f1344@nixpkgs.nixlore.dev>
In-Reply-To: <187265@nixpkgs.nixlore.dev>
References: <187265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187265/commits/0c39386f13442bd3d95d2a51ab53af067d308e03
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sumo/default.nix           | 35 +++++++++----------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/sumo/default.nix b/pkgs/development/python-modules/sumo/default.nix
index 430f20c5bfa7..f26ceb4ab135 100644
--- a/pkgs/development/python-modules/sumo/default.nix
+++ b/pkgs/development/python-modules/sumo/default.nix
@@ -13,11 +13,12 @@
 , spglib
 , castepxbin
 , pytestCheckHook
+, colormath
 }:
 
 buildPythonPackage rec {
   pname = "sumo";
-  version = "2.3.2";
+  version = "2.3.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -26,39 +27,37 @@ buildPythonPackage rec {
     owner = "SMTG-UCL";
     repo = "sumo";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-hY1rQG4s5j/lVvu5e+5e+GamKrYpviqxaWmq1qB6ejU=";
+    sha256 = "sha256-XEs4lLbVwN00UDnDC0kUNlut9RFXPfcyevBA1f1UqSU=";
   };
 
+  postPatch = ''
+    # Loosen castepxbin dependency version pinning
+    # https://github.com/SMTG-UCL/sumo/issues/173
+    substituteInPlace setup.py \
+      --replace "castepxbin==0.1.0" "castepxbin>=0.1.0"
+  '';
+
   nativeBuildInputs = [
     cython
   ];
 
   propagatedBuildInputs = [
-    spglib
-    numpy
-    scipy
+    castepxbin
+    colormath
     h5py
-    pymatgen
-    phonopy
     matplotlib
+    numpy
+    phonopy
+    pymatgen
+    scipy
     seekpath
-    castepxbin
+    spglib
   ];
 
   checkInputs = [
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # slight disagreement between caastepxbin versions
-    "test_castep_phonon_read_bands"
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "castepxbin==0.1.0" "castepxbin>=0.1.0"
-  '';
-
   pythonImportsCheck = [
     "sumo"
   ];
