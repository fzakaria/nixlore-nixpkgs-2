From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.paver: add missing input
Date: Sat, 21 Jan 2023 15:46:37 +0000
Message-ID: <211952.patch.9cef2ea597d6@nixpkgs.nixlore.dev>
In-Reply-To: <211952@nixpkgs.nixlore.dev>
References: <211952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211952/commits/9cef2ea597d6bf277c4e02a9a04ccc3b777ab26a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paver/default.nix          | 44 ++++++++++++++-----
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/paver/default.nix b/pkgs/development/python-modules/paver/default.nix
index 8721ef3dd601..d46d6eaa2934 100644
--- a/pkgs/development/python-modules/paver/default.nix
+++ b/pkgs/development/python-modules/paver/default.nix
@@ -1,33 +1,53 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, nose
 , cogapp
+, fetchPypi
 , mock
+, nose
+, pytestCheckHook
+, pythonOlder
+, six
 , virtualenv
 }:
 
 buildPythonPackage rec {
+  pname = "paver";
   version = "1.3.4";
-  pname   = "Paver";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "d3e6498881485ab750efe40c5278982a9343bc627e137b11adced627719308c7";
+    pname = "Paver";
+    inherit version;
+    hash = "sha256-0+ZJiIFIWrdQ7+QMUniYKpNDvGJ+E3sRrc7WJ3GTCMc=";
   };
 
-  buildInputs = [ cogapp mock virtualenv ];
+  propagatedBuildInputs = [
+    six
+  ];
+
+  checkInputs = [
+    cogapp
+    mock
+    nose
+    pytestCheckHook
+    virtualenv
+  ];
 
-  propagatedBuildInputs = [ nose ];
+  pythonImportsCheck = [
+    "paver"
+  ];
 
-  # the tests do not pass
-  doCheck = false;
+  disabledTestPaths = [
+    # Test depends on distutils
+    "paver/tests/test_setuputils.py"
+  ];
 
   meta = with lib; {
     description = "A Python-based build/distribution/deployment scripting tool";
-    homepage    = "https://github.com/paver/paver";
+    homepage = "https://github.com/paver/paver";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.unix;
   };
-
 }
