From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.mongoengine: update inputs
Date: Fri, 15 Sep 2023 17:47:35 +0000
Message-ID: <255329.patch.207cbedb4ed8@nixpkgs.nixlore.dev>
In-Reply-To: <255329@nixpkgs.nixlore.dev>
References: <255329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255329/commits/207cbedb4ed8e7cb1b72ec0d37e2e857afc5bd03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
- switch to pytestCheckHook
- add format
---
 .../python-modules/mongoengine/default.nix    | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/mongoengine/default.nix b/pkgs/development/python-modules/mongoengine/default.nix
index c4b7b7135e2b..7a031212c127 100644
--- a/pkgs/development/python-modules/mongoengine/default.nix
+++ b/pkgs/development/python-modules/mongoengine/default.nix
@@ -1,19 +1,19 @@
 { lib
+, blinker
 , buildPythonPackage
 , fetchFromGitHub
-, pymongo
-, isPy27
-, six
-, blinker
-, nose
 , pillow
-, coverage
+, pymongo
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "mongoengine";
   version = "0.27.0";
-  disabled = isPy27;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "MongoEngine";
@@ -24,31 +24,26 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pymongo
-    six
   ];
 
   nativeCheckInputs = [
-    nose
-    pillow
-    coverage
     blinker
+    pillow
+    pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "coverage==4.2" "coverage" \
-      --replace "pymongo>=3.4,<=4.0" "pymongo"
-  '';
-
-  # tests require mongodb running in background
+  # Tests require mongodb running in background
   doCheck = false;
 
-  pythonImportsCheck = [ "mongoengine" ];
+  pythonImportsCheck = [
+    "mongoengine"
+  ];
 
   meta = with lib; {
-    description = "MongoEngine is a Python Object-Document Mapper for working with MongoDB";
+    description = "Object-Document Mapper for working with MongoDB";
     homepage = "http://mongoengine.org/";
+    changelog = "https://github.com/MongoEngine/mongoengine/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ ];
   };
 }
