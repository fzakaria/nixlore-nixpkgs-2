From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Enabled multiple tests and cleaned up lists
Date: Mon, 10 May 2021 12:04:04 +0000
Message-ID: <122442.patch.ffab6576db3b@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442/commits/ffab6576db3b67552b69ebfd227217c780fc9f9b
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enabled and fixed multiple previously disabled tests
- Removed unneeded dependencies stdenv and git
- Sorted lists
- Parallelized the test suite
---
 .../python-modules/ansible-lint/default.nix   | 58 +++++++++++++------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index 980732f8e7cb..fd869d0720c1 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -1,21 +1,19 @@
 { lib
-, stdenv
-, fetchPypi
 , buildPythonPackage
 , isPy27
+, fetchPypi
+, python
 , ansible
+, enrich
+, flaky
 , pyyaml
-, ruamel-yaml
 , rich
-, pytestCheckHook
-, pytest-xdist
-, git
-, wcmatch
-, enrich
-, python
+, ruamel-yaml
 , tenacity
-, flaky
+, wcmatch
 , yamllint
+, pytest-xdist
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -31,9 +29,35 @@ buildPythonPackage rec {
 
   buildInputs = [ python ];
 
-  propagatedBuildInputs = [ ansible enrich pyyaml rich ruamel-yaml wcmatch tenacity flaky yamllint ];
+  propagatedBuildInputs = [
+    ansible
+    enrich
+    flaky
+    pyyaml
+    rich
+    ruamel-yaml
+    tenacity
+    wcmatch
+    yamllint
+  ];
+
+  checkInputs = [
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "--numprocesses" "auto"
+  ];
 
-  checkInputs = [ pytestCheckHook pytest-xdist git ];
+  postPatch = ''
+    # fixes test_get_yaml_files_umlaut and test_run_inside_role_dir
+    substituteInPlace src/ansiblelint/file_utils.py \
+      --replace 'os.path.join(root, name)' 'os.path.normpath(os.path.join(root, name))'
+    # fixes test_custom_kinds
+    substituteInPlace src/ansiblelint/file_utils.py \
+      --replace "if name.endswith('.yaml') or name.endswith('.yml')" ""
+  '';
 
   preCheck = ''
     # ansible wants to write to $HOME and crashes if it can't
@@ -44,19 +68,15 @@ buildPythonPackage rec {
     export PATH=$PATH:$PWD/src/ansiblelint
     ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
     patchShebangs src/ansiblelint/__main__.py
+
+    # create symlink like in the git repo so test_included_tasks does not fail
+    ln -s ../roles examples/playbooks/roles
   '';
 
   disabledTests = [
     # requires network
     "test_prerun_reqs_v1"
     "test_prerun_reqs_v2"
-    # Assertion error with negative numbers; maybe requieres an ansible update?
-    "test_included_tasks"
-
-    "test_get_yaml_files_umlaut"
-    "test_run_inside_role_dir"
-    "test_custom_kinds"
-    "test_rule_no_handler"
   ];
 
   makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
