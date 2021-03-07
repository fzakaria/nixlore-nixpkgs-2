From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/81] pythonPackages.mocket: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:36 +0000
Message-ID: <115303.patch.337dfab4c335@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/337dfab4c33588fe04ebd8a41d9d1b36731d8e30
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mocket/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
index 6a9301d61e37..0f0bec4a02d9 100644
--- a/pkgs/development/python-modules/mocket/default.nix
+++ b/pkgs/development/python-modules/mocket/default.nix
@@ -42,12 +42,12 @@ buildPythonPackage rec {
     sure
   ];
 
-  pytestFlagsArray = [
-    "--ignore=tests/main/test_pook.py" # pook is not packaged
-    "--ignore=tests/main/test_redis.py" # requires a live redis instance
+  disabledTestPaths = [
+    "tests/main/test_pook.py" # pook is not packaged
+    "tests/main/test_redis.py" # requires a live redis instance
   ] ++ lib.optionals (pythonOlder "3.8") [
     # uses IsolatedAsyncioTestCase which is only available >= 3.8
-    "--ignore=tests/tests38/test_http_aiohttp.py"
+    "tests38/test_http_aiohttp.py"
   ];
 
   disabledTests = [
