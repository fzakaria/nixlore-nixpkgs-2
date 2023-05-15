From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ansible-lint: Remove from python-modules
Date: Mon, 15 May 2023 23:22:10 +0000
Message-ID: <232115.patch.4a98f3a90093@nixpkgs.nixlore.dev>
In-Reply-To: <232115@nixpkgs.nixlore.dev>
References: <232115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232115/commits/4a98f3a900935feec206b0ef4cb9130256418aa4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an application, not a library.

https://ansible-lint.readthedocs.io/usage/
---
 .../python-modules/ansible-lint/default.nix   | 114 ------------------
 pkgs/tools/admin/ansible/lint.nix             |  95 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 5 files changed, 97 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ansible-lint/default.nix
 create mode 100644 pkgs/tools/admin/ansible/lint.nix

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
deleted file mode 100644
index f50b333065f6..000000000000
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, setuptools-scm
-, ansible-core
-, black
-, filelock
-, flaky
-, jsonschema
-, packaging
-, pythonOlder
-, pytest-xdist
-, pytestCheckHook
-, pythonRelaxDepsHook
-, pyyaml
-, rich
-, ruamel-yaml
-, subprocess-tee
-, wcmatch
-, yamllint
-}:
-
-buildPythonPackage rec {
-  pname = "ansible-lint";
-  version = "6.16.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-34Lzk18SCeMHRAjurl6DfM7G/VLB0xJmif9BJKuwpcs=";
-  };
-
-  postPatch = ''
-    # it is fine if lint tools are missing
-    substituteInPlace conftest.py \
-      --replace "sys.exit(1)" ""
-  '';
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-    pythonRelaxDepsHook
-  ];
-
-  pythonRelaxDeps = [
-    "ruamel.yaml"
-  ];
-
-  propagatedBuildInputs = [
-    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
-    ansible-core
-    black
-    filelock
-    jsonschema
-    packaging
-    pyyaml
-    rich
-    ruamel-yaml
-    subprocess-tee
-    wcmatch
-    yamllint
-  ];
-
-  # tests can't be easily run without installing things from ansible-galaxy
-  doCheck = false;
-
-  nativeCheckInputs = [
-    flaky
-    pytest-xdist
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    # ansible wants to write to $HOME and crashes if it can't
-    export HOME=$(mktemp -d)
-    export PATH=$PATH:${lib.makeBinPath [ ansible-core ]}
-
-    # create a working ansible-lint executable
-    export PATH=$PATH:$PWD/src/ansiblelint
-    ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
-    patchShebangs src/ansiblelint/__main__.py
-
-    # create symlink like in the git repo so test_included_tasks does not fail
-    ln -s ../roles examples/playbooks/roles
-  '';
-
-  disabledTests = [
-    # requires network
-    "test_cli_auto_detect"
-    "test_install_collection"
-    "test_prerun_reqs_v1"
-    "test_prerun_reqs_v2"
-    "test_require_collection_wrong_version"
-    # re-execs ansible-lint which does not works correct
-    "test_custom_kinds"
-    "test_run_inside_role_dir"
-    "test_run_multiple_role_path_no_trailing_slash"
-    "test_runner_exclude_globs"
-    "test_discover_lintables_umlaut"
-  ];
-
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-core ]}" ];
-
-  meta = with lib; {
-    description = "Best practices checker for Ansible";
-    homepage = "https://github.com/ansible/ansible-lint";
-    changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sengaya ];
-  };
-}
diff --git a/pkgs/tools/admin/ansible/lint.nix b/pkgs/tools/admin/ansible/lint.nix
new file mode 100644
index 000000000000..589e4284299b
--- /dev/null
+++ b/pkgs/tools/admin/ansible/lint.nix
@@ -0,0 +1,95 @@
+{ lib
+, python3
+, fetchPypi
+, ansible
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ansible-lint";
+  version = "6.16.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-34Lzk18SCeMHRAjurl6DfM7G/VLB0xJmif9BJKuwpcs=";
+  };
+
+  postPatch = ''
+    # it is fine if lint tools are missing
+    substituteInPlace conftest.py \
+      --replace "sys.exit(1)" ""
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    setuptools-scm
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "ruamel.yaml"
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
+    ansible-core
+    black
+    filelock
+    jsonschema
+    packaging
+    pyyaml
+    rich
+    ruamel-yaml
+    subprocess-tee
+    wcmatch
+    yamllint
+  ];
+
+  # tests can't be easily run without installing things from ansible-galaxy
+  doCheck = false;
+
+  nativeCheckInputs = with python3.pkgs; [
+    flaky
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # ansible wants to write to $HOME and crashes if it can't
+    export HOME=$(mktemp -d)
+    export PATH=$PATH:${lib.makeBinPath [ ansible ]}
+
+    # create a working ansible-lint executable
+    export PATH=$PATH:$PWD/src/ansiblelint
+    ln -rs src/ansiblelint/__main__.py src/ansiblelint/ansible-lint
+    patchShebangs src/ansiblelint/__main__.py
+
+    # create symlink like in the git repo so test_included_tasks does not fail
+    ln -s ../roles examples/playbooks/roles
+  '';
+
+  disabledTests = [
+    # requires network
+    "test_cli_auto_detect"
+    "test_install_collection"
+    "test_prerun_reqs_v1"
+    "test_prerun_reqs_v2"
+    "test_require_collection_wrong_version"
+    # re-execs ansible-lint which does not works correct
+    "test_custom_kinds"
+    "test_run_inside_role_dir"
+    "test_run_multiple_role_path_no_trailing_slash"
+    "test_runner_exclude_globs"
+    "test_discover_lintables_umlaut"
+  ];
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible ]}" ];
+
+  meta = with lib; {
+    description = "Best practices checker for Ansible";
+    homepage = "https://github.com/ansible/ansible-lint";
+    changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sengaya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2246de4b9d11..5bec83390d0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17567,7 +17567,7 @@ with pkgs;
 
   ansible-later = with python3.pkgs; toPythonApplication ansible-later;
 
-  ansible-lint = with python3.pkgs; toPythonApplication ansible-lint;
+  ansible-lint = callPackage ../tools/admin/ansible/lint.nix { };
 
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
   antlr3_4 = callPackage ../development/tools/parsing/antlr/3.4.nix { };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 85f68182349d..5eb1ee78bb4c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -36,6 +36,7 @@ mapAliases ({
   abodepy = jaraco-abode; # added 2023-02-01
   aioh2 = throw "aioh2 has been removed because it is abandoned and broken."; # Added 2022-03-30
   ansible-base = throw "ansible-base has been removed, because it is end of life"; # added 2022-03-30
+  ansible-lint = throw "ansible-lint has been promoted to a top-level attribute"; # Added 2023-05-16
   anyjson = throw "anyjson has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   argon2_cffi = argon2-cffi; # added 2022-05-09
   APScheduler = apscheduler; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc10f81e28b8..4087aa14a5c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -500,8 +500,6 @@ self: super: with self; {
 
   ansible-later = callPackage ../development/python-modules/ansible-later { };
 
-  ansible-lint = callPackage ../development/python-modules/ansible-lint { };
-
   ansible-runner = callPackage ../development/python-modules/ansible-runner { };
 
   ansi = callPackage ../development/python-modules/ansi { };
