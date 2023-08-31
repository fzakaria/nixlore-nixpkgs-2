From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.logbook: use pytestCheckHook, little cleanup
Date: Thu, 31 Aug 2023 13:51:10 +0000
Message-ID: <252579.patch.cd8cd842a179@nixpkgs.nixlore.dev>
In-Reply-To: <252579@nixpkgs.nixlore.dev>
References: <252579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252579/commits/cd8cd842a1798c63d0ed7fef8d368da82610ffad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logbook/default.nix        | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index e6d155760d51d..4ef43a6cf255b 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -1,4 +1,12 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, pytest, mock, brotli }:
+{ lib
+, brotli
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, mock
+, pip
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "logbook";
@@ -10,14 +18,13 @@ buildPythonPackage rec {
     sha256 = "1s1gyfw621vid7qqvhddq6c3z2895ci4lq3g0r1swvpml2nm9x36";
   };
 
-  nativeCheckInputs = [ pytest ] ++ lib.optionals (!isPy3k) [ mock ];
 
   propagatedBuildInputs = [ brotli ];
 
-  checkPhase = ''
-    find tests -name \*.pyc -delete
-    py.test tests
-  '';
+  nativeCheckInputs = [
+    pip
+    pytestCheckHook
+  ] ++ lib.optionals (!isPy3k) [ mock ];
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
@@ -26,5 +33,6 @@ buildPythonPackage rec {
     homepage = "https://pythonhosted.org/Logbook/";
     description = "A logging replacement for Python";
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
   };
 }
