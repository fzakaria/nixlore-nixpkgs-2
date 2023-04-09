From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.et_xmlfile: move to pytestCheckHook
Date: Sun, 09 Apr 2023 08:03:36 +0000
Message-ID: <225384.patch.429aff605527@nixpkgs.nixlore.dev>
In-Reply-To: <225384@nixpkgs.nixlore.dev>
References: <225384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225384/commits/429aff605527ad9a78140f97ee11e9cd306d6bb4
X-GitHub-Login: fabaff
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
