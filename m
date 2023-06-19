From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commitizen: 2.42.1 -> 3.5.2
Date: Mon, 19 Jun 2023 05:56:32 +0000
Message-ID: <238521.patch.7650ed178569@nixpkgs.nixlore.dev>
In-Reply-To: <238521@nixpkgs.nixlore.dev>
References: <238521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238521/commits/7650ed17856969b7fcc8f2de332e47423934307f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/commitizen/default.nix | 49 ++++++++++---------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
index ab15b09a4d18..5528a29847c0 100644
--- a/pkgs/applications/version-management/commitizen/default.nix
+++ b/pkgs/applications/version-management/commitizen/default.nix
@@ -1,76 +1,82 @@
-{ buildPythonApplication
+{ argcomplete
+, buildPythonApplication
 , charset-normalizer
 , colorama
 , commitizen
 , decli
+, deprecated
 , fetchFromGitHub
 , git
+, importlib-metadata
 , jinja2
 , lib
+, nix-update-script
 , packaging
 , poetry-core
+, pre-commit
 , py
 , pytest-freezer
 , pytest-mock
 , pytest-regressions
 , pytestCheckHook
+, pythonRelaxDepsHook
 , pyyaml
 , questionary
 , termcolor
 , testers
 , tomlkit
 , typing-extensions
-, argcomplete
-, nix-update-script
-, pre-commit
 }:
 
 buildPythonApplication rec {
   pname = "commitizen";
-  version = "2.42.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-lrZfMqmslwx3B2WkvFosm3EmCHgpZEA/fOzR6UYf6f8=";
+    hash = "sha256-4m3NCnGUX9lHCk6czwzxXLqf8GLi2u2A/crBZYTyplA=";
   };
 
   format = "pyproject";
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'charset-normalizer = "^2.1.0"' 'charset-normalizer = "*"' \
-      --replace 'argcomplete = ">=1.12.1,<2.1"' 'argcomplete = ">=1.12.1"'
-  '';
+  pythonRelaxDeps = [
+    "decli"
+  ];
 
   propagatedBuildInputs = [
+    argcomplete
     charset-normalizer
-    termcolor
-    questionary
     colorama
     decli
-    tomlkit
+    importlib-metadata
     jinja2
+    packaging
     pyyaml
-    argcomplete
+    questionary
+    termcolor
+    tomlkit
     typing-extensions
-    packaging
   ];
 
   doCheck = true;
 
   nativeCheckInputs = [
+    argcomplete
+    deprecated
+    git
     pre-commit
     py
-    pytestCheckHook
     pytest-freezer
     pytest-mock
     pytest-regressions
-    argcomplete
-    git
+    pytestCheckHook
   ];
 
   # the tests require a functional git installation
@@ -90,10 +96,7 @@ buildPythonApplication rec {
     "test_bump_on_git_with_hooks_no_verify_enabled"
     "test_bump_on_git_with_hooks_no_verify_disabled"
     "test_bump_pre_commit_changelog"
-    "test_bump_pre_commit_changelog_fails_always"
     "test_get_commits_with_signature"
-    # fatal: not a git repository (or any of the parent directories): .git
-    "test_commitizen_debug_excepthook"
   ];
 
   passthru = {
