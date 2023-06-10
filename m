From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pyobihai: enable tests
Date: Sat, 10 Jun 2023 19:44:12 +0000
Message-ID: <237095.patch.7532b6dcb4c5@nixpkgs.nixlore.dev>
In-Reply-To: <237095@nixpkgs.nixlore.dev>
References: <237095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237095/commits/7532b6dcb4c53bf70c67cb0ff2cae47bbd580250
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobihai/default.nix       | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyobihai/default.nix b/pkgs/development/python-modules/pyobihai/default.nix
index d0358cc7c6d4..1038c162556a 100644
--- a/pkgs/development/python-modules/pyobihai/default.nix
+++ b/pkgs/development/python-modules/pyobihai/default.nix
@@ -1,7 +1,8 @@
 { lib
 , buildPythonPackage
 , defusedxml
-, fetchPypi
+, fetchFromGitHub
+, pytestCheckHook
 , pythonOlder
 , requests
 }:
@@ -13,10 +14,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  # GitHub release, https://github.com/dshokouhi/pyobihai/issues/10
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vOyVnPUZlHuWoezpndPjq4vvvb6Pqvy+O15im9P9ja4=";
+  src = fetchFromGitHub {
+    owner = "ejpenney";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-tDPu/ceH7+7AnxokADDfl+G56B0+ri8RxXxXEyWa61Q=";
   };
 
   propagatedBuildInputs = [
@@ -24,16 +26,17 @@ buildPythonPackage rec {
     requests
   ];
 
-  # Project has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "pyobihai"
   ];
 
   meta = with lib; {
-    description = "Python package to interact with Obihai devices";
-    homepage = "https://github.com/dshokouhi/pyobihai";
+    description = "Module to interact with Obihai devices";
+    homepage = "https://github.com/ejpenney/pyobihai";
     changelog = "https://github.com/ejpenney/pyobihai/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
