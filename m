From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fix broken tests
Date: Mon, 10 May 2021 12:04:02 +0000
Message-ID: <122442.patch.2fcbae03ffd9@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442/commits/2fcbae03ffd97f4c96bc4d760f9b6f0d17ca80c7
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add missing test dependencies
- Enable tests on darwin again
- Adapt list of disabled tests
---
 .../python-modules/ansible-lint/default.nix        | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 10bb73b2044e..8a19bf318699 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -14,6 +14,8 @@
 , enrich
 , python
 , tenacity
+, flaky
+, yamllint
 }:
 
 buildPythonPackage rec {
@@ -34,7 +36,7 @@ buildPythonPackage rec {
 
   buildInputs = [ python ];
 
-  propagatedBuildInputs = [ ansible enrich pyyaml rich ruamel-yaml wcmatch tenacity ];
+  propagatedBuildInputs = [ ansible enrich pyyaml rich ruamel-yaml wcmatch tenacity flaky yamllint ];
 
   checkInputs = [ pytestCheckHook pytest-xdist git ];
 
@@ -54,20 +56,14 @@ buildPythonPackage rec {
     "test_prerun_reqs_v1"
     "test_prerun_reqs_v2"
     # Assertion error with negative numbers; maybe requieres an ansible update?
-    "test_negative"
-    "test_example"
-    "test_playbook"
     "test_included_tasks"
-    "test_long_line"
 
     "test_get_yaml_files_umlaut"
     "test_run_inside_role_dir"
-    "test_role_handler_positive"
+    "test_custom_kinds"
+    "test_rule_no_handler"
   ];
 
-  # fails to run tests due to issues with temporary directory
-  doCheck = !stdenv.isDarwin;
-
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
 
   meta = with lib; {
