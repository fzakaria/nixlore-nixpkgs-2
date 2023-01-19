From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.starlette: update dependencies
Date: Thu, 19 Jan 2023 19:42:06 +0000
Message-ID: <211638.patch.196eb8a7cd92@nixpkgs.nixlore.dev>
In-Reply-To: <211638@nixpkgs.nixlore.dev>
References: <211638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211638/commits/196eb8a7cd92f106a9f111c85fc853d85df8c277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/starlette/default.nix      | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 2166ec0ea4f8..54fe677dab22 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -6,20 +6,15 @@
 
 # runtime
 , ApplicationServices
-, aiofiles
 , anyio
-, contextlib2
 , itsdangerous
 , jinja2
 , python-multipart
 , pyyaml
+, httpx
 , typing-extensions
 
 # tests
-, requests
-, aiosqlite
-, databases
-, httpx
 , pytestCheckHook
 , pythonOlder
 , trio
@@ -30,7 +25,7 @@ buildPythonPackage rec {
   version = "0.23.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "encode";
@@ -49,25 +44,19 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    aiofiles
     anyio
     itsdangerous
     jinja2
     python-multipart
     pyyaml
-    requests
-  ] ++ lib.optionals (pythonOlder "3.8") [
+    httpx
+  ] ++ lib.optionals (pythonOlder "3.10") [
     typing-extensions
-  ] ++ lib.optionals (pythonOlder "3.7") [
-    contextlib2
   ] ++ lib.optionals stdenv.isDarwin [
     ApplicationServices
   ];
 
   nativeCheckInputs = [
-    aiosqlite
-    databases
-    httpx
     pytestCheckHook
     trio
     typing-extensions
