From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cookiecutter: improve derivation, enable tests
Date: Fri, 25 Aug 2023 03:08:16 +0000
Message-ID: <251281.patch.8a270607a051@nixpkgs.nixlore.dev>
In-Reply-To: <251281@nixpkgs.nixlore.dev>
References: <251281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251281/commits/8a270607a0513aa511737be4f6b5e4832e9e4372
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cookiecutter/default.nix   |  65 +++++++--
 .../cookiecutter/patch-test-paths.diff        | 138 ++++++++++++++++++
 2 files changed, 187 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/python-modules/cookiecutter/patch-test-paths.diff

diff --git a/pkgs/development/python-modules/cookiecutter/default.nix b/pkgs/development/python-modules/cookiecutter/default.nix
index d7ae5934d6d5b..a24c4f30be957 100644
--- a/pkgs/development/python-modules/cookiecutter/default.nix
+++ b/pkgs/development/python-modules/cookiecutter/default.nix
@@ -1,6 +1,20 @@
-{ lib, buildPythonPackage, fetchPypi, isPyPy
-, pytest, pytest-cov, pytest-mock, freezegun, safety, pre-commit
-, jinja2, future, binaryornot, click, jinja2-time, requests
+{ lib
+, bash
+, python
+, buildPythonPackage
+, fetchFromGitHub
+, fetchPypi
+, substituteAll
+, git
+, isPyPy
+, pytestCheckHook
+, pytest-mock
+, freezegun
+, jinja2
+, future
+, binaryornot
+, click
+, requests
 , python-slugify
 , pyyaml
 , arrow
@@ -10,6 +24,7 @@
 buildPythonPackage rec {
   pname = "cookiecutter";
   version = "2.3.0";
+  format = "setuptools";
 
   # not sure why this is broken
   disabled = isPyPy;
@@ -19,34 +34,52 @@ buildPythonPackage rec {
     hash = "sha256-lCp5SYF0f21/Q51uSdOdyRqaZBKDYUFgyTxHTHLCliE=";
   };
 
-  nativeCheckInputs = [
-    pytest
-    pytest-cov
-    pytest-mock
-    freezegun
-    safety
-    pre-commit
+  patches = [
+    (substituteAll {
+      src = ./patch-test-paths.diff;
+      python = python.interpreter;
+      bash = "${bash}/bin/bash";
+    })
   ];
+
+  # this yields a lighter derivation without the pytest-cov dependency
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace " --cov-report term-missing --cov=cookiecutter" ""
+  '';
+
   propagatedBuildInputs = [
     binaryornot
     jinja2
     click
     pyyaml
-    jinja2-time
     python-slugify
     requests
     arrow
     rich
   ];
 
-  # requires network access for cloning git repos
-  doCheck = false;
-  checkPhase = ''
-    pytest
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    freezegun
+    git
+  ];
+
+  preCheck = ''
+    # some tests access the user config path inside the home directory
+    export HOME=$TMPDIR
   '';
 
+  disabledTests = [
+    # tests if the CLI can be invoked in a clean environment by clearing
+    # PYTHONPATH. this works when run in a virtual environment but not in
+    # nixpkgs, which uses PYTHONPATH to supply package dependencies
+    "test_should_invoke_main"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/audreyr/cookiecutter";
+    homepage = "https://github.com/cookiecutter/cookiecutter";
     description = "A command-line utility that creates projects from project templates";
     license = licenses.bsd3;
     maintainers = with maintainers; [ kragniz ];
diff --git a/pkgs/development/python-modules/cookiecutter/patch-test-paths.diff b/pkgs/development/python-modules/cookiecutter/patch-test-paths.diff
new file mode 100644
index 0000000000000..26e31ff3e3390
--- /dev/null
+++ b/pkgs/development/python-modules/cookiecutter/patch-test-paths.diff
@@ -0,0 +1,138 @@
+diff --git a/tests/test-generate-files-permissions/input{{cookiecutter.permissions}}/script.sh b/tests/test-generate-files-permissions/input{{cookiecutter.permissions}}/script.sh
+index 0402dbb..ec0cb29 100755
+--- a/tests/test-generate-files-permissions/input{{cookiecutter.permissions}}/script.sh
++++ b/tests/test-generate-files-permissions/input{{cookiecutter.permissions}}/script.sh
+@@ -1,3 +1,3 @@
+-#!/bin/bash
++#!@bash@
+ 
+ # some bash script
+diff --git a/tests/test-pyshellhooks/hooks/post_gen_project.sh b/tests/test-pyshellhooks/hooks/post_gen_project.sh
+index d244dce..61cbf53 100755
+--- a/tests/test-pyshellhooks/hooks/post_gen_project.sh
++++ b/tests/test-pyshellhooks/hooks/post_gen_project.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ 
+ echo 'post generation hook';
+ touch 'shell_post.txt'
+diff --git a/tests/test-pyshellhooks/hooks/pre_gen_project.sh b/tests/test-pyshellhooks/hooks/pre_gen_project.sh
+index 351b6af..3a7e383 100755
+--- a/tests/test-pyshellhooks/hooks/pre_gen_project.sh
++++ b/tests/test-pyshellhooks/hooks/pre_gen_project.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ 
+ echo 'post generation hook';
+ touch 'shell_pre.txt'
+diff --git a/tests/test-shellhooks/hooks/post_gen_project.sh b/tests/test-shellhooks/hooks/post_gen_project.sh
+index d244dce..61cbf53 100755
+--- a/tests/test-shellhooks/hooks/post_gen_project.sh
++++ b/tests/test-shellhooks/hooks/post_gen_project.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ 
+ echo 'post generation hook';
+ touch 'shell_post.txt'
+diff --git a/tests/test-shellhooks/hooks/pre_gen_project.sh b/tests/test-shellhooks/hooks/pre_gen_project.sh
+index 8eae15f..380e9fb 100755
+--- a/tests/test-shellhooks/hooks/pre_gen_project.sh
++++ b/tests/test-shellhooks/hooks/pre_gen_project.sh
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!@bash@
+ 
+ echo 'pre generation hook';
+ touch 'shell_pre.txt'
+diff --git a/tests/test_generate_hooks.py b/tests/test_generate_hooks.py
+index a57e0db..1184977 100644
+--- a/tests/test_generate_hooks.py
++++ b/tests/test_generate_hooks.py
+@@ -125,7 +125,7 @@ def test_run_failing_hook_removes_output_directory():
+     hook_path = os.path.join(hooks_path, 'pre_gen_project.py')
+ 
+     with Path(hook_path).open('w') as f:
+-        f.write("#!/usr/bin/env python\n")
++        f.write("#!@python@\n")
+         f.write("import sys; sys.exit(1)\n")
+ 
+     with pytest.raises(FailedHookException) as excinfo:
+@@ -154,7 +154,7 @@ def test_run_failing_hook_preserves_existing_output_directory():
+     hook_path = os.path.join(hooks_path, 'pre_gen_project.py')
+ 
+     with Path(hook_path).open('w') as f:
+-        f.write("#!/usr/bin/env python\n")
++        f.write("#!@python@\n")
+         f.write("import sys; sys.exit(1)\n")
+ 
+     os.mkdir('inputhooks')
+diff --git a/tests/test_hooks.py b/tests/test_hooks.py
+index 9abd66a..3c44aa0 100644
+--- a/tests/test_hooks.py
++++ b/tests/test_hooks.py
+@@ -22,7 +22,7 @@ def make_test_repo(name, multiple_hooks=False):
+     Path(template, 'README.rst').write_text("foo\n===\n\nbar\n")
+ 
+     with Path(hook_dir, 'pre_gen_project.py').open('w') as f:
+-        f.write("#!/usr/bin/env python\n")
++        f.write("#!@python@\n")
+         f.write("# -*- coding: utf-8 -*-\n")
+         f.write("from __future__ import print_function\n")
+         f.write("\n")
+@@ -41,7 +41,7 @@ def make_test_repo(name, multiple_hooks=False):
+         post = 'post_gen_project.sh'
+         filename = os.path.join(hook_dir, post)
+         with Path(filename).open('w') as f:
+-            f.write("#!/bin/bash\n")
++            f.write("#!@bash@\n")
+             f.write("\n")
+             f.write("echo 'post generation hook';\n")
+             f.write("touch 'shell_post.txt'\n")
+@@ -61,7 +61,7 @@ def make_test_repo(name, multiple_hooks=False):
+             pre = 'pre_gen_project.sh'
+             filename = os.path.join(hook_dir, pre)
+             with Path(filename).open('w') as f:
+-                f.write("#!/bin/bash\n")
++                f.write("#!@bash@\n")
+                 f.write("\n")
+                 f.write("echo 'post generation hook';\n")
+                 f.write("touch 'shell_pre.txt'\n")
+@@ -189,7 +189,7 @@ class TestExternalHooks:
+                 f.write("echo. >{{cookiecutter.file}}\n")
+         else:
+             with Path(hook_path).open('w') as fh:
+-                fh.write("#!/bin/bash\n")
++                fh.write("#!@bash@\n")
+                 fh.write("\n")
+                 fh.write("echo 'post generation hook';\n")
+                 fh.write("touch 'shell_post.txt'\n")
+@@ -222,7 +222,7 @@ class TestExternalHooks:
+         tests_dir = os.path.join(self.repo_path, 'input{{hooks}}')
+ 
+         with Path(hook_path).open('w') as f:
+-            f.write("#!/usr/bin/env python\n")
++            f.write("#!@python@\n")
+             f.write("import sys; sys.exit(1)\n")
+ 
+         with utils.work_in(self.repo_path):
+@@ -239,7 +239,7 @@ def dir_with_hooks(tmp_path):
+ 
+     pre_hook_content = textwrap.dedent(
+         """
+-        #!/usr/bin/env python
++        #!@python@
+         # -*- coding: utf-8 -*-
+         print('pre_gen_project.py~')
+         """
+@@ -249,7 +249,7 @@ def dir_with_hooks(tmp_path):
+ 
+     post_hook_content = textwrap.dedent(
+         """
+-        #!/usr/bin/env python
++        #!@python@
+         # -*- coding: utf-8 -*-
+         print('post_gen_project.py~')
+         """
