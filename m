From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/79] pythonPackages.mocket: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 21:01:30 +0000
Message-ID: <115365.patch.04b2b9fc0d35@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/04b2b9fc0d353034c42073201fde4da7f2bd0334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mocket/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index 76b64be7430b..723813baeee4 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -45,12 +45,11 @@ buildPythonPackage rec {
     pook
   ];
 
-  pytestFlagsArray = [
-    # Requires a live Redis instance
-    "--ignore=tests/main/test_redis.py"
+  disabledTestPaths = [
+    "tests/main/test_redis.py" # requires a live redis instance
   ] ++ lib.optionals (pythonOlder "3.8") [
-    # Uses IsolatedAsyncioTestCase which is only available >= 3.8
-    "--ignore=tests/tests38/test_http_aiohttp.py"
+    # uses IsolatedAsyncioTestCase which is only available >= 3.8
+    "tests38/test_http_aiohttp.py"
   ];
 
   disabledTests = [
