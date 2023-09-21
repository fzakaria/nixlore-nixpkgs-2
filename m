From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.msgpack: 1.0.5 -> 1.0.6
Date: Thu, 21 Sep 2023 13:47:53 +0000
Message-ID: <256497.patch.b907fe51eca6@nixpkgs.nixlore.dev>
In-Reply-To: <256497@nixpkgs.nixlore.dev>
References: <256497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256497/commits/b907fe51eca60d818766fb6d9618acf63988925f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/msgpack/msgpack-python/compare/v1.0.5...v1.0.6
Changelog: https://github.com/msgpack/msgpack-python/blob/v1.0.6/ChangeLog.rst
---
 .../python-modules/msgpack/default.nix         | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/msgpack/default.nix b/pkgs/development/python-modules/msgpack/default.nix
index 18287c641989..4c70742b4a21 100644
--- a/pkgs/development/python-modules/msgpack/default.nix
+++ b/pkgs/development/python-modules/msgpack/default.nix
@@ -1,25 +1,29 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 , pythonOlder
 , setuptools
+, cython_3
 }:
 
 buildPythonPackage rec {
   pname = "msgpack";
-  version = "1.0.5";
-  format = "setuptools";
+  version = "1.0.6";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-wHVUQoTq3Fzdxw9HVzMdmdy8FrK71ISdFfiq5M820xw=";
+  src = fetchFromGitHub {
+    owner = "msgpack";
+    repo = "msgpack-python";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-x2/upux5CnHBoP0OjN6ffSJxOAhqDs+zWx0MeXVn8XA=";
   };
 
   nativeBuildInputs = [
     setuptools
+    cython_3
   ];
 
   nativeCheckInputs = [
