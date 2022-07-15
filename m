From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.ttp: 0.8.4 -> 0.9.1
Date: Fri, 15 Jul 2022 18:01:15 +0000
Message-ID: <181620.patch.e5ddae0cc066@nixpkgs.nixlore.dev>
In-Reply-To: <181620@nixpkgs.nixlore.dev>
References: <181620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181620/commits/e5ddae0cc066df617e79f1e2fd284490761de912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttp/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ttp/default.nix b/pkgs/development/python-modules/ttp/default.nix
index a484ed9f76ac..afa66b288ab2 100644
--- a/pkgs/development/python-modules/ttp/default.nix
+++ b/pkgs/development/python-modules/ttp/default.nix
@@ -9,6 +9,7 @@
 , netmiko
 , openpyxl
 , pytestCheckHook
+, poetry-core
 , pyyaml
 , tabulate
 , ttp-templates
@@ -17,16 +18,20 @@
 
 buildPythonPackage rec {
   pname = "ttp";
-  version = "0.8.4";
-  format = "setuptools";
+  version = "0.9.1";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = pname;
-    rev = version;
-    hash = "sha256-vuKlddqm8KirqAJyvBPfRb5Nw9zo4Fl1bwbfVMhmH9g=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-FhuIYXktcNnOVX+KU5cDOd2Qk7AcWaSKvfB/BZYpsZo=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
   propagatedBuildInputs = [
     # https://github.com/dmulyalin/ttp/blob/master/docs/source/Installation.rst#additional-dependencies
     cerberus
@@ -87,6 +92,8 @@ buildPythonPackage rec {
     "test_child_group_do_not_start_if_no_parent_started"
     # Assertion Error
     "test_in_threads_parsing"
+    # missing env var
+    "test_ttp_templates_dir_env_variable"
   ];
 
   pytestFlagsArray = [
