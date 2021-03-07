From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/79] pythonPackages.pyfxa: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:41 +0000
Message-ID: <115365.patch.87dfa5826387@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/87dfa5826387dab77364ec5365be73d527923a3b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfxa/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
index eb5403c2b968..86e603a91682 100644
--- a/pkgs/development/python-modules/pyfxa/default.nix
+++ b/pkgs/development/python-modules/pyfxa/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi
 , requests, cryptography, pybrowserid, hawkauthlib, six
-, grequests, mock, responses, pytest, pyjwt }:
+, grequests, mock, responses, pytestCheckHook, pyjwt }:
 
 buildPythonPackage rec {
   pname = "PyFxA";
@@ -21,17 +21,18 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    grequests mock responses pytest
+    grequests mock responses pytestCheckHook
   ];
 
   # test_oath is mostly network calls
-  checkPhase = ''
-    pytest --ignore=fxa/tests/test_oauth.py
-  '';
+  disabledTestPaths = [
+    "fxa/tests/test_oauth.py"
+  ];
 
   meta = with lib; {
     description = "Firefox Accounts client library for Python";
     homepage = "https://github.com/mozilla/PyFxA";
     license = licenses.mpl20;
+    maintainers = [ ];
   };
 }
