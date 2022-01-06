From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncclick: 8.0.1.3 -> 8.0.3
Date: Thu, 06 Jan 2022 13:41:24 +0000
Message-ID: <153722.patch.60b2bac2c78e@nixpkgs.nixlore.dev>
In-Reply-To: <153722@nixpkgs.nixlore.dev>
References: <153722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153722/commits/60b2bac2c78e372a73edcb82d47ab1f2d9141df4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncclick/default.nix            | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/asyncclick/default.nix b/pkgs/development/python-modules/asyncclick/default.nix
index e49fda936c83..ef97bf3e9e2e 100644
--- a/pkgs/development/python-modules/asyncclick/default.nix
+++ b/pkgs/development/python-modules/asyncclick/default.nix
@@ -10,7 +10,8 @@
 
 buildPythonPackage rec {
   pname = "asyncclick";
-  version = "8.0.1.3";
+  version = "8.0.3";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
@@ -18,7 +19,7 @@ buildPythonPackage rec {
     owner = "python-trio";
     repo = pname;
     rev = version;
-    sha256 = "03b8zz8i3aqzxr3ffzb4sxnrcm3gsk9r4hmr0fkml1ahi754bx2r";
+    sha256 = "sha256-7yTiRGvYhxPPoQyl5loGmQga4pSYRuvekvpJDN3ru18=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -36,13 +37,10 @@ buildPythonPackage rec {
     trio
   ];
 
-  disabledTests = [
-    # RuntimeWarning: coroutine 'Context.invoke' was never awaited
-    "test_context_invoke_type"
+  pythonImportsCheck = [
+    "click"
   ];
 
-  pythonImportsCheck = [ "asyncclick" ];
-
   meta = with lib; {
     description = "Python composable command line utility";
     homepage = "https://github.com/python-trio/asyncclick";
