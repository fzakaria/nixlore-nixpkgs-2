From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/81] pythonPackages.pyfxa: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:13:47 +0000
Message-ID: <115303.patch.49bfe9b5abaf@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/49bfe9b5abaf877232e530a8479796e0cd4db561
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
