From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: 1.37.0 -> 1.48.0
Date: Wed, 04 May 2022 17:57:03 +0000
Message-ID: <171560.patch.ea97665645dd@nixpkgs.nixlore.dev>
In-Reply-To: <171560@nixpkgs.nixlore.dev>
References: <171560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171560/commits/ea97665645ddbe7094ba98eedb05471ca6cd812d
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump version to latest release
Patch deprecated use of click.get_terminal_size
Update dependency: aws-sam-translator: 1.42.0 -> 1.45.0
add comment about skipped test
---
 .../python-modules/aws-sam-translator/default.nix         | 6 ++++--
 pkgs/development/tools/aws-sam-cli/default.nix            | 8 ++++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index ca01e35a3c55..e6d35bb351aa 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.42.0";
+  version = "1.45.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "serverless-application-model";
     rev = "v${version}";
-    sha256 = "sha256-pjcRsmxPL4lbgDopW+wKQRkRcqebLPTd95JTL8PiWtc=";
+    sha256 = "sha256-4X2wFLJQMMvL2/fzUkzl3ngSp0uOiTUBAwFrsv1Z3MA=";
   };
 
   propagatedBuildInputs = [
@@ -48,6 +48,8 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError: Expected 7 errors, found 9:
     "test_errors_13_error_definitionuri"
+    # NoRegionFound("AWS Region cannot be found")
+    "test_region_configuration"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 0bbe2056be54..bef90f7cbbb5 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -5,11 +5,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.37.0";
+  version = "1.48.0";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    hash = "sha256-XE3g2mKwAiaJvi0ShVScnCKrmz7ujaQgOeFXuYwtP4g=";
+    hash = "sha256-6bxVF47i1iCtY7TmKgKZmWsq9BiyXGvKxlJyIyXemDg=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication rec {
     docker
     flask
     jmespath
+    markupsafe
     requests
     serverlessrepo
     tomlkit
@@ -38,12 +39,15 @@ python3.pkgs.buildPythonApplication rec {
 
   # fix over-restrictive version bounds
   postPatch = ''
+    sed -e '5i import shutil' -e 's/click.get_terminal_size/shutil.get_terminal_size/' -i samcli/commands/_utils/table_print.py
     substituteInPlace requirements/base.txt \
       --replace "aws_lambda_builders==" "aws-lambda-builders #" \
       --replace "click~=7.1" "click~=8.0" \
       --replace "dateparser~=1.0" "dateparser>=0.7" \
       --replace "docker~=4.2.0" "docker>=4.2.0" \
       --replace "Flask~=1.1.2" "Flask~=2.0" \
+      --replace "jmespath~=0.10.0" "jmespath #" \
+      --replace "MarkupSafe==2.0.1" "MarkupSafe #" \
       --replace "PyYAML~=5.3" "PyYAML #" \
       --replace "regex==" "regex #" \
       --replace "requests==" "requests #" \
