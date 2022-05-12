From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] pip-audit: 2.0.0 -> 2.2.1
Date: Thu, 12 May 2022 18:01:03 +0000
Message-ID: <172729.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
In-Reply-To: <172729@nixpkgs.nixlore.dev>
References: <172729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172729/commits/1d17d14cb72c8a3d122827c53f6d30bd9e490314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pip-audit/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
index f8dd0d94806d..8f700761d163 100644
--- a/pkgs/development/tools/pip-audit/default.nix
+++ b/pkgs/development/tools/pip-audit/default.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "pip-audit";
-  version = "2.0.0";
+  version = "2.2.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-JHRUYugptbsbqyXy5IxBVQq1NNbTR1xdt791ZQ2jP7s=";
+    hash = "sha256-ji61783imVlvoBaDMTxQwbf1L1G4lJbOFZ1FjcNOT/8=";
   };
 
   propagatedBuildInputs = [
@@ -54,7 +54,12 @@ buildPythonApplication rec {
     "pip_audit"
   ];
 
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
+
   disabledTestPaths = [
+    # Tests require network access
     "test/dependency_source/test_requirement.py"
     "test/dependency_source/test_resolvelib.py"
     "test/service/test_pypi.py"
@@ -62,8 +67,11 @@ buildPythonApplication rec {
   ];
 
   disabledTests = [
+    # Tests requrire network access
     "test_get_pip_cache"
     "test_virtual_env"
+    "test_pyproject_source"
+    "test_pyproject_source_duplicate_deps"
   ];
 
   meta = with lib; {
