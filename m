From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sanic-testing: fix tests
Date: Wed, 24 May 2023 10:16:09 +0000
Message-ID: <233790.patch.12aae0c63fa2@nixpkgs.nixlore.dev>
In-Reply-To: <233790@nixpkgs.nixlore.dev>
References: <233790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233790/commits/12aae0c63fa2f02e6831a1316f95e127133f9d9a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic-testing/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sanic-testing/tests.nix b/pkgs/development/python-modules/sanic-testing/tests.nix
index a8871c0b5139..7c2b94d9590c 100644
--- a/pkgs/development/python-modules/sanic-testing/tests.nix
+++ b/pkgs/development/python-modules/sanic-testing/tests.nix
@@ -1,5 +1,4 @@
 { buildPythonPackage
-, sanic
 , sanic-testing
 , pytest-asyncio
 , pytestCheckHook
@@ -10,6 +9,7 @@ buildPythonPackage {
   inherit (sanic-testing) version;
 
   src = sanic-testing.testsout;
+  format = "other";
 
   dontBuild = true;
   dontInstall = true;
@@ -17,7 +17,7 @@ buildPythonPackage {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-    sanic
+    sanic-testing
   ];
 
   pythonImportsCheck = [
