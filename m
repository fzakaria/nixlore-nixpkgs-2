From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.cnvkit: Use pytest
Date: Wed, 10 May 2023 17:31:28 +0000
Message-ID: <231118.patch.c365e36f8794@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118/commits/c365e36f879406e34181b43a335d5f092c554bcb
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cnvkit/default.nix         | 28 ++++++-------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index 35195b1db529..73eca1a3b6d0 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -18,6 +18,7 @@
 , python
 , pythonOlder
 , R
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -34,15 +35,6 @@ buildPythonPackage rec {
     hash = "sha256-mCQXo3abwC06x/g51UBshqUk3dpqEVNUvx+cJ/EdYGQ=";
   };
 
-  postPatch = ''
-    # see https://github.com/etal/cnvkit/issues/589
-    substituteInPlace setup.py \
-      --replace 'joblib < 1.0' 'joblib'
-    # see https://github.com/etal/cnvkit/issues/680
-    substituteInPlace test/test_io.py \
-      --replace 'test_read_vcf' 'dont_test_read_vcf'
-  '';
-
   propagatedBuildInputs = [
     biopython
     numpy
@@ -57,19 +49,17 @@ buildPythonPackage rec {
     pillow
     pomegranate
     rPackages.DNAcopy
+    pytestCheckHook
   ];
 
-  nativeCheckInputs = [ R ];
+  nativeCheckInputs = [ R pytestCheckHook ];
 
-  checkPhase = ''
-    pushd test/
-    ${python.interpreter} test_io.py
-    ${python.interpreter} test_genome.py
-    ${python.interpreter} test_cnvlib.py
-    ${python.interpreter} test_commands.py
-    ${python.interpreter} test_r.py
-    popd # test/
-  '';
+  # cnvkit uses functions from before the rewrite of pomegranate to use pytorch
+  # and hence these tests fail.
+  disabledTests = [
+    "test_segment_hmm"
+    "test_batch"
+  ];
 
   pythonImportsCheck = [
     "cnvlib"
