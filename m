From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonpath-ng: fix build
Date: Mon, 12 Apr 2021 14:47:13 +0000
Message-ID: <119231.patch.8811817e3e17@nixpkgs.nixlore.dev>
In-Reply-To: <119231@nixpkgs.nixlore.dev>
References: <119231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119231/commits/8811817e3e1735223d0ce799d13fed4ef7ffb816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was still using `disabledTestFiles` which should have been
migrated to `disabledTestPaths`, which led to reinclusion of a test file
that requires a dependency (oslotest), which we have not packaged yet.
---
 pkgs/development/python-modules/jsonpath-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index a623c859e168..da3a03c2a3e0 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook ];
 
-  disabledTestFiles = [
+  disabledTestPaths = [
     # Exclude tests that require oslotest
     "tests/test_jsonpath_rw_ext.py"
   ];
