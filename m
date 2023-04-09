From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/64] python310Packages.et_xmlfile: move to pytestCheckHook
Date: Sun, 09 Apr 2023 21:36:12 +0000
Message-ID: <225505.patch.a064b696adb0@nixpkgs.nixlore.dev>
In-Reply-To: <225505@nixpkgs.nixlore.dev>
References: <225505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225505/commits/a064b696adb0fe228432afd0713a427016245877
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/et_xmlfile/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
index 88028bae07e3..f09d0042003a 100644
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ b/pkgs/development/python-modules/et_xmlfile/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , lxml
-, pytest
+, pytestCheckHook
 , pythonOlder
 }:
 
@@ -21,13 +21,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     lxml
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    py.test $out
-  '';
-
   pythonImportsCheck = [
     "et_xmlfile"
   ];
