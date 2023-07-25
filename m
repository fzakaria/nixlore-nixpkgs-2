From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] python3Packages.flask: 2.2.5 -> 2.3.2
Date: Tue, 25 Jul 2023 05:57:02 +0000
Message-ID: <245320.patch.59093eec5a9f@nixpkgs.nixlore.dev>
In-Reply-To: <245320@nixpkgs.nixlore.dev>
References: <245320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245320/commits/59093eec5a9f1306cf4329248740e1fc972409c8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask/default.nix          | 33 +++++++++++++------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index b7914ad3777e..2535d6aef8fd 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -1,15 +1,17 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , asgiref
+, blinker
 , click
 , importlib-metadata
 , itsdangerous
 , jinja2
 , python-dotenv
-, werkzeug
 , pytestCheckHook
 , pythonOlder
+, setuptools
+, werkzeug
   # used in passthru.tests
 , flask-limiter
 , flask-restful
@@ -19,19 +21,29 @@
 
 buildPythonPackage rec {
   pname = "flask";
-  version = "2.2.5";
+  version = "2.3.2";
+
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    pname = "Flask";
-    inherit version;
-    hash = "sha256-7e6bCn/yZiG9WowQ/0hK4oc3okENmbC7mmhQx/uXeqA=";
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = "flask";
+    rev = "refs/tags/${version}";
+    hash = "sha256-hxEPWLGoKQSmjocogDdLz3hIvT/GQ/V4+BZ55jIxlE8=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
-    click
-    itsdangerous
-    jinja2
     werkzeug
+    jinja2
+    itsdangerous
+    click
+    blinker
   ] ++ lib.optional (pythonOlder "3.10") importlib-metadata;
 
   nativeCheckInputs = [
@@ -41,6 +53,7 @@ buildPythonPackage rec {
   passthru.tests = {
     inherit flask-limiter flask-restful flask-restx moto;
   };
+
   passthru.optional-dependencies = {
     dotenv = [ python-dotenv ];
     async = [ asgiref ];
