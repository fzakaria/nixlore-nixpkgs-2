From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/81] pythonPackages.vcrpy: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:14:07 +0000
Message-ID: <115303.patch.0ff9c16663dc@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/0ff9c16663dc1e6fd27921556b9d4645c3ac21ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcrpy/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vcrpy/default.nix b/pkgs/development/python-modules/vcrpy/default.nix
index e67bbc59e932..53698bdf0dc6 100644
--- a/pkgs/development/python-modules/vcrpy/default.nix
+++ b/pkgs/development/python-modules/vcrpy/default.nix
@@ -6,7 +6,7 @@
 , mock
 , contextlib2
 , wrapt
-, pytest
+, pytestCheckHook
 , pytest-httpbin
 , yarl
 , pythonOlder
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     pytest-httpbin
   ];
 
@@ -35,14 +35,19 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.3") [ contextlib2 mock ]
   ++ lib.optionals (pythonAtLeast "3.4") [ yarl ];
 
-  checkPhase = ''
-    py.test --ignore=tests/integration -k "not TestVCRConnection"
-  '';
+  disabledTestPaths = [
+    "tests/integration"
+  ];
+
+  disabledTests = [
+    "TestVCRConnection"
+  ];
 
   meta = with lib; {
     description = "Automatically mock your HTTP interactions to simplify and speed up testing";
     homepage = "https://github.com/kevin1024/vcrpy";
     license = licenses.mit;
+    maintainers = [ ];
   };
 }
 
