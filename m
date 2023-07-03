From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.python-kasa: 0.5.1 -> 0.5.2
Date: Mon, 03 Jul 2023 10:52:38 +0000
Message-ID: <241260.patch.3095204c38fd@nixpkgs.nixlore.dev>
In-Reply-To: <241260@nixpkgs.nixlore.dev>
References: <241260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241260/commits/3095204c38fd8f837ef0660d2254b56a0d382007
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: python-kasa/python-kasa@refs/tags/0.5.1...0.5.2

Changelog: https://github.com/python-kasa/python-kasa/blob/0.5.2/CHANGELOG.md
---
 .../python-modules/python-kasa/default.nix    | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index ab7ae435f56e..acbb9383e12b 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -1,10 +1,12 @@
 { lib
+, anyio
 , asyncclick
 , buildPythonPackage
 , fetchFromGitHub
-, importlib-metadata
-, pydantic
+, kasa-crypt
+, orjson
 , poetry-core
+, pydantic
 , pytest-asyncio
 , pytest-mock
 , pytestCheckHook
@@ -14,16 +16,16 @@
 
 buildPythonPackage rec {
   pname = "python-kasa";
-  version = "0.5.1";
+  version = "0.5.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-vp2r842f9A2lEFLhUcHyGZavAWT4Ke9mH+FAlGucdqo=";
+    hash = "sha256-+ezs8mj3TRmeIhKPxyov9BPdNkhj0ri4FgoZdW7O8tA=";
   };
 
   nativeBuildInputs = [
@@ -31,8 +33,8 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    anyio
     asyncclick
-    importlib-metadata
     pydantic
   ];
 
@@ -43,6 +45,13 @@ buildPythonPackage rec {
     voluptuous
   ];
 
+  passthru.optional-dependencies = {
+    speedup = [
+      kasa-crypt
+      orjson
+    ];
+  };
+
   pytestFlagsArray = [
     "--asyncio-mode=auto"
   ];
