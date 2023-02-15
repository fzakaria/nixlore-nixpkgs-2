From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mocket: Resolve test failures
Date: Wed, 15 Feb 2023 18:34:56 +0000
Message-ID: <216511.patch.e1206492f359@nixpkgs.nixlore.dev>
In-Reply-To: <216511@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511/commits/e1206492f3590511f2c7f8208e07896fb36edc0c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pytest-asyncio in order to allow async tests to run. They were
previously silently skipped with a warning.

Disable three more tests (test_http*_session) that depend on Internet
connectivity and thus fail in sandboxed builds.
---
 pkgs/development/python-modules/mocket/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index c36747d3ddc7..9e107c2d443a 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -2,12 +2,14 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
+, pythonAtLeast
 , isPy3k
 , decorator
 , http-parser
 , python-magic
 , urllib3
 , pytestCheckHook
+, pytest-asyncio
 , pytest-mock
 , aiohttp
 , fastapi
@@ -38,6 +40,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-mock
     aiohttp
     fastapi
@@ -54,6 +57,10 @@ buildPythonPackage rec {
   pytestFlagsArray = [
     # Requires a live Redis instance
     "--ignore=tests/main/test_redis.py"
+  ] ++ lib.optionals (pythonAtLeast "3.11") [
+    # Do not work with newer versions of pytest-asyncio
+    "--ignore=tests/main/test_http_aiohttp.py"
+    "--ignore=tests/tests38/test_http_aiohttp.py"
   ] ++ lib.optionals (pythonOlder "3.8") [
     # Uses IsolatedAsyncioTestCase which is only available >= 3.8
     "--ignore=tests/tests38/test_http_aiohttp.py"
