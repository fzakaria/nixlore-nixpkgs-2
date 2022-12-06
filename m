From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] terraform-compliance: rename GitPython
Date: Tue, 06 Dec 2022 20:30:56 +0000
Message-ID: <204850.patch.06cc63538579@nixpkgs.nixlore.dev>
In-Reply-To: <204850@nixpkgs.nixlore.dev>
References: <204850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204850/commits/06cc6353857978127bff3317cf1e3e3f7f0d3ed5
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-compliance/default.nix  | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-compliance/default.nix b/pkgs/applications/networking/cluster/terraform-compliance/default.nix
index e60c4f14e306..b386aeb7421c 100644
--- a/pkgs/applications/networking/cluster/terraform-compliance/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-compliance/default.nix
@@ -1,5 +1,5 @@
 { lib
-, GitPython
+, gitpython
 , buildPythonApplication
 , emoji
 , fetchFromGitHub
@@ -18,7 +18,6 @@ buildPythonApplication rec {
   pname = "terraform-compliance";
   version = "1.2.11";
 
-  # No tests in Pypi package
   src = fetchFromGitHub {
     owner = "eerkunt";
     repo = pname;
@@ -31,7 +30,9 @@ buildPythonApplication rec {
       --replace "IPython==7.16.1" "IPython"
   '';
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   disabledTests = [
     "test_which_success"
@@ -39,7 +40,7 @@ buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = [
-    GitPython
+    gitpython
     emoji
     filetype
     ipython
