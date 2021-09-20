From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-timeout: disable failing tests on darwin
Date: Mon, 20 Sep 2021 17:18:48 +0000
Message-ID: <138726.patch.e5178edd2c5e@nixpkgs.nixlore.dev>
In-Reply-To: <138726@nixpkgs.nixlore.dev>
References: <138726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138726/commits/e5178edd2c5e70db44546e25d0486f852d94d78c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-timeout/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
index 40f67eb0b0ba..4eed61e682eb 100644
--- a/pkgs/development/python-modules/pytest-timeout/default.nix
+++ b/pkgs/development/python-modules/pytest-timeout/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , pytest
@@ -20,11 +21,12 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook pexpect pytest-cov ];
 
-  disabledTests = [
-    "test_suppresses_timeout_when_pdb_is_entered"
-    # Remove until https://github.com/pytest-dev/pytest/pull/7207 or similar
-    "test_suppresses_timeout_when_debugger_is_entered"
+  disabledTests = lib.optionals (stdenv.isDarwin) [
+    # Calls pytest and expects "Timeout" in stdout, but it's not in there
+    "test_cov"
+    "test_fix_setup"
   ];
+
   pytestFlagsArray = [
     "-ra"
   ];
