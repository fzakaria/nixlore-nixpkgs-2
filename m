From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/69] python310Packages.aiohttp-remotes: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:11 +0000
Message-ID: <251880.patch.4910ec9cbcb5@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/4910ec9cbcb5093f4e46eeace3e72b9982df231f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-remotes/default.nix               | 39 +++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
index ae0cbf998417b..4b893e4a770cc 100644
--- a/pkgs/development/python-modules/aiohttp-remotes/default.nix
+++ b/pkgs/development/python-modules/aiohttp-remotes/default.nix
@@ -1,7 +1,9 @@
 { lib
 , aiohttp
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
+, flit-core
 , pytest-aiohttp
 , pytestCheckHook
 , pythonOlder
@@ -11,25 +13,23 @@
 buildPythonPackage rec {
   pname = "aiohttp-remotes";
   version = "1.2.0";
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "aiohttp_remotes";
     inherit version;
-    sha256 = "f95c3a6be5e2de746a85ce9af49ec548da6db8378d7e81bb171ec77b13562a6c";
+    hash = "sha256-+Vw6a+Xi3nRqhc6a9J7FSNptuDeNfoG7Fx7HexNWKmw=";
   };
 
-  propagatedBuildInputs = [
-    aiohttp
-  ] ++ lib.optionals (pythonOlder "3.7") [
-    typing-extensions
-  ];
-
-  nativeCheckInputs = [
-    pytest-aiohttp
-    pytestCheckHook
+  patches = [
+    # https://github.com/aio-libs/aiohttp-remotes/pull/355
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/aio-libs/aiohttp-remotes/commit/3d39ee9a03a1c96b8e798dc6acf98165da31da1f.patch";
+      hash = "sha256-PSxEYHtl8R7m7fOUmyYukkKHXww0HbmGGfXEVgU092U=";
+    })
   ];
 
   postPatch = ''
@@ -37,10 +37,27 @@ buildPythonPackage rec {
       --replace " --no-cov-on-fail --cov-branch --cov=aiohttp_remotes --cov-report=term --cov-report=html" ""
   '';
 
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+  ] ++ lib.optionals (pythonOlder "3.7") [
+    typing-extensions
+  ];
+
   pythonImportsCheck = [
     "aiohttp_remotes"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
   pytestFlagsArray = [
     "-W"
     "ignore::DeprecationWarning"
