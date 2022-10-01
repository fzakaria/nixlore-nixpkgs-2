From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python310Packages.starlette: 0.20.4 -> 0.21.0
Date: Sat, 01 Oct 2022 15:10:41 +0000
Message-ID: <193923.patch.c1419d273700@nixpkgs.nixlore.dev>
In-Reply-To: <193923@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923/commits/c1419d273700b81c6d0ecbb8ee481ababa29f9f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/encode/starlette/releases/tag/0.21.0

- switch to httpx
- remove aiofiles which was replaces by anyio
- update disabled
---
 .../python-modules/starlette/default.nix      | 58 ++++++++-----------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 6d96df91c4f5..4c35f8dbb696 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -1,65 +1,51 @@
 { lib
 , stdenv
+, aiosqlite
+, anyio
+, ApplicationServices
 , buildPythonPackage
+, databases
 , fetchFromGitHub
-, fetchpatch
-, aiofiles
-, anyio
-, contextlib2
+, hatchling
+, httpx
 , itsdangerous
 , jinja2
-, python-multipart
-, pyyaml
-, requests
-, aiosqlite
-, databases
 , pytestCheckHook
+, python-multipart
 , pythonOlder
+, pyyaml
 , trio
 , typing-extensions
-, ApplicationServices
 }:
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "0.20.4";
-  format = "setuptools";
+  version = "0.21.0";
+  format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-vP2TJPn9lRGnLGkO8lUmnsoT6rSnhuWDD3WqNk76SM0=";
+    hash = "sha256-wZtlKCD7eE4sCKfhFgWXywACAes8uo4HXkicJAMcgqk=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/encode/starlette/commit/ab70211f0e1fb7390668bf4891eeceda8d9723a0.diff";
-      excludes = [ "requirements.txt" ]; # conflicts
-      hash = "sha256-UHf4c4YUWp/1I1vD8J0hMewdlfkmluA+FyGf9ZsSv3Y=";
-    })
+  nativeBuildInputs = [
+    hatchling
   ];
 
-  postPatch = ''
-    # remove coverage arguments to pytest
-    sed -i '/--cov/d' setup.cfg
-  '';
-
   propagatedBuildInputs = [
-    aiofiles
     anyio
+    httpx
     itsdangerous
     jinja2
     python-multipart
     pyyaml
-    requests
-  ] ++ lib.optionals (pythonOlder "3.8") [
+  ] ++ lib.optionals (pythonOlder "3.10") [
     typing-extensions
-  ] ++ lib.optionals (pythonOlder "3.7") [
-    contextlib2
-  ] ++ lib.optionals stdenv.isDarwin [
+  ] ++ lib.optional stdenv.isDarwin [
     ApplicationServices
   ];
 
@@ -72,7 +58,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # asserts fail due to inclusion of br in Accept-Encoding
+    # Asserts fail due to inclusion of br in Accept-Encoding
     "test_websocket_headers"
     "test_request_headers"
   ];
@@ -81,9 +67,15 @@ buildPythonPackage rec {
     "starlette"
   ];
 
+  pytestFlagsArray = [
+    # DeprecationWarning: Please use rfc3986.validators.Validator instead. This method will be eventually removed.
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = with lib; {
-    homepage = "https://www.starlette.io/";
     description = "The little ASGI framework that shines";
+    homepage = "https://www.starlette.io/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ wd15 ];
   };
