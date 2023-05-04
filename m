From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyrevolve: add changelog to meta
Date: Thu, 04 May 2023 20:37:36 +0000
Message-ID: <229965.patch.774fc98ec6aa@nixpkgs.nixlore.dev>
In-Reply-To: <229965@nixpkgs.nixlore.dev>
References: <229965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229965/commits/774fc98ec6aa2ceb59cac1a4c19d152f459e3306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add format
---
 .../python-modules/pyrevolve/default.nix      | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
index e99c547198db..754baf91ad38 100644
--- a/pkgs/development/python-modules/pyrevolve/default.nix
+++ b/pkgs/development/python-modules/pyrevolve/default.nix
@@ -6,11 +6,15 @@
 , cython
 , numpy
 , pytest
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyrevolve";
   version = "2.2.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "devitocodes";
@@ -19,8 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-JLDn3WEBcdO8YYzt/MWOHB/1kcmbmZUsiH00/4Uwlxo=";
   };
 
-  nativeBuildInputs = [ versioneer cython ];
-  propagatedBuildInputs = [ contexttimer numpy ];
+  nativeBuildInputs = [
+    versioneer
+    cython
+  ];
+
+  propagatedBuildInputs = [
+    contexttimer
+    numpy
+  ];
 
   nativeCheckInputs = [ pytest ];
   # Using approach bellow bcs the tests fail with the pytestCheckHook, throwing the following error
@@ -30,10 +41,13 @@ buildPythonPackage rec {
     pytest
   '';
 
-  pythonImportsCheck = [ "pyrevolve" ];
+  pythonImportsCheck = [
+    "pyrevolve"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/devitocodes/pyrevolve";
+    changelog = "https://github.com/devitocodes/pyrevolve/releases/tag/v${version}";
     description = "Python library to manage checkpointing for adjoints";
     license = licenses.epl10;
     maintainers = with maintainers; [ atila ];
