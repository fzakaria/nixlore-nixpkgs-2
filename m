From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.grapheme: disable tests
Date: Tue, 11 Jan 2022 14:35:26 +0000
Message-ID: <154570.patch.88326c18bcb4@nixpkgs.nixlore.dev>
In-Reply-To: <154570@nixpkgs.nixlore.dev>
References: <154570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154570/commits/88326c18bcb4aefa2b7c85637bb841da389641ed
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grapheme/default.nix       | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/grapheme/default.nix b/pkgs/development/python-modules/grapheme/default.nix
index 54e0b45bbc34..965b1a1d2197 100644
--- a/pkgs/development/python-modules/grapheme/default.nix
+++ b/pkgs/development/python-modules/grapheme/default.nix
@@ -1,8 +1,13 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "grapheme";
   version = "0.6.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -11,12 +16,18 @@ buildPythonPackage rec {
     sha256 = "1jiwc3w05c8kh22s3zk7a8km8na3plqc5zimb2qcyxxy3grbkhj4";
   };
 
-  pythonImportsCheck = [ "grapheme" ];
+  # Tests are no available on PyPI
+  # https://github.com/alvinlindstam/grapheme/issues/18
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "grapheme"
+  ];
 
   meta = with lib; {
+    description = "Python package for grapheme aware string handling";
     homepage = "https://github.com/alvinlindstam/grapheme";
-    description = "A python package for grapheme aware string handling";
-    maintainers = with maintainers; [ creator54 ];
     license = licenses.mit;
+    maintainers = with maintainers; [ creator54 ];
   };
 }
