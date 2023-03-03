From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.py_stringmatching: normalize pname
Date: Fri, 03 Mar 2023 15:37:15 +0000
Message-ID: <219375.patch.9bedd92dd902@nixpkgs.nixlore.dev>
In-Reply-To: <219375@nixpkgs.nixlore.dev>
References: <219375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219375/commits/9bedd92dd9022a395f89aff29286bebc9fd94900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py_stringmatching/default.nix   | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
index 9479fbe9c814..8c49de1e5287 100644
--- a/pkgs/development/python-modules/py_stringmatching/default.nix
+++ b/pkgs/development/python-modules/py_stringmatching/default.nix
@@ -8,20 +8,26 @@
 }:
 
 buildPythonPackage rec {
-  pname = "py_stringmatching";
+  pname = "py-stringmatching";
   version = "0.4.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "py_stringmatching";
+    inherit version;
     sha256 = "sha256-khubsWOzEN80HDOCORMgT3sMqfajGfW0UUCDAL03je4=";
   };
 
-  nativeCheckInputs = [ nose ];
+  propagatedBuildInputs = [
+    numpy
+    six
+  ];
 
-  propagatedBuildInputs = [ numpy six ];
+  nativeCheckInputs = [
+    nose
+  ];
 
   pythonImportsCheck = [
     "py_stringmatching"
