From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] setuptoolsDepsVersionsHook: init
Date: Mon, 25 Apr 2022 23:38:49 +0000
Message-ID: <170346.patch.860f4f4d74fe@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346/commits/860f4f4d74fed383227181dc2363751c627b6c27
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a common pattern here in nixpkgs for Python applications: when a
Python package ships with either a requirements.txt or setup.py file, we
generally end up having to modify its version restriction, otherwise we have
build failures since we package only one specific version of each package
normally.

However, this end up being done in a completely ad-hoc way: some people
use substituteInPlace, some others use sed, others uses patches, etc.
In many cases, the code ends up being buggy, so it may work in one
version and breaks on the next one. We can instead implement one
standard way of doing this, and trying to be a correct as possible.

So this is what this commit does: it implements a new build hook, that
when called will automatically patch requirements.txt file (only, for
now). It uses a proper parser so it should be much more correct than
ad-hoc patching it with sed/substituteInPlace too.
---
 .../interpreters/python/hooks/default.nix     | 19 ++++-
 .../hooks/setuptools-deps-versions-hook.sh    | 38 +++++++++
 ...ols-requirements-txt-deps-versions-hook.py | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 4 files changed, 138 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/setuptools-deps-versions-hook.sh
 create mode 100644 pkgs/development/interpreters/python/hooks/setuptools-requirements-txt-deps-versions-hook.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1a0618225a37..808145d03034 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -1,11 +1,12 @@
 # Hooks for building Python packages.
-{ python
-, lib
-, makeSetupHook
+{ lib
 , disabledIf
-, isPy3k
 , ensureNewerSourcesForZipFilesHook
 , findutils
+, isPy3k
+, makeSetupHook
+, python
+, pythonOlder
 }:
 
 let
@@ -61,6 +62,16 @@ in rec {
       };
     } ./flit-build-hook.sh) {};
 
+  setuptoolsDepsVersionsHook = disabledIf (pythonOlder "3.7") callPackage ({ requirements-parser }:
+    makeSetupHook {
+      name = "fix-python-deps-hook";
+      deps = [ requirements-parser ];
+      substitutions = {
+        inherit pythonInterpreter;
+        setuptoolsRequirementsTxtDepsVersionsHookPy = ./setuptools-requirements-txt-deps-versions-hook.py;
+      };
+    } ./setuptools-deps-versions-hook.sh) {};
+
   pipBuildHook = callPackage ({ pip, wheel }:
     makeSetupHook {
       name = "pip-build-hook.sh";
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-deps-versions-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-deps-versions-hook.sh
new file mode 100644
index 000000000000..7c6fb24b8b33
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/setuptools-deps-versions-hook.sh
@@ -0,0 +1,38 @@
+# shellcheck shell=bash
+
+# Setup hook that fixes Python dependencies versions.
+#
+# Example usage in a derivation:
+#
+#   { …, pythonPackages, … }:
+#
+#   pythonPackages.buildPythonPackage {
+#     …
+#     nativeBuildInputs = [ pythonPackages.setuptoolsDepsVersionsHook ];
+#
+#     # Location of the requirements.txt file, supports Python's glob
+#     # Defaults to `**/requirements*.txt`
+#     requirementsTxt = "requirements_*.txt";
+#
+#     # This will relax the dependency restrictions
+#     # e.g.: abc>1,<=2 -> abc
+#     relaxPythonDeps = [ "abc" ];
+#     # This will relax all dependencies restrictions instead
+#     # relaxPythonDeps = true;
+#     # This will remove the dependency
+#     # e.g.: cde>1,<=2 -> <nothing>
+#     removePythonDeps = [ "cde" ];
+#     # This will remove all dependencies from the project
+#     # removePythonDeps = true;
+#     …
+#   }
+
+setuptoolsDepsVersionsHook() {
+    echo "Executing setuptoolsDepsVersionsHook"
+
+    # Exporting env vars so the Python interpreter can see them
+    export requirementsTxt relaxPythonDeps removePythonDeps NIX_DEBUG
+    @pythonInterpreter@ @setuptoolsRequirementsTxtDepsVersionsHookPy@
+}
+
+preBuild+=" setuptoolsDepsVersionsHook"
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-requirements-txt-deps-versions-hook.py b/pkgs/development/interpreters/python/hooks/setuptools-requirements-txt-deps-versions-hook.py
new file mode 100644
index 000000000000..f60bf5c2a55b
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/setuptools-requirements-txt-deps-versions-hook.py
@@ -0,0 +1,84 @@
+import os
+import sys
+from glob import iglob
+from shutil import copyfile
+from tempfile import NamedTemporaryFile
+
+import requirements
+
+
+try:
+    NIX_DEBUG = int(os.environ.get("NIX_DEBUG", "0")) >= 7
+except ValueError:
+    NIX_DEBUG = False
+
+
+def debug_msg(*args):
+    if NIX_DEBUG:
+        print(f"setuptoolsDepsVersionsHook:", *args, file=sys.stderr)
+
+
+def fix_deps(requirements_txt, relax_python_deps, remove_python_deps):
+    with NamedTemporaryFile(mode="w") as tmp:
+        with open(requirements_txt, mode="r") as f:
+            for req in requirements.parse(f):
+                if remove_python_deps == True or req.name in remove_python_deps:
+                    if isinstance(remove_python_deps, list):
+                        remove_python_deps.remove(req.name)
+                    debug_msg(f"Removing '{req.name}' dependency")
+                    continue
+                elif relax_python_deps == True or req.name in relax_python_deps:
+                    if isinstance(relax_python_deps, list):
+                        relax_python_deps.remove(req.name)
+                    debug_msg(f"Relaxing '{req.name}' dependency")
+                    print(req.name, file=tmp)
+                else:
+                    print(req.line, file=tmp)
+
+        # Should have replaced all declared removePythonDeps/relaxPythonDeps
+        assert (
+            remove_python_deps == True or remove_python_deps == []
+        ), f"These declared deps in removePythonDeps were not found in '{requirements_txt}' file: {remove_python_deps}"
+        assert (
+            relax_python_deps == True or relax_python_deps == []
+        ), f"These declared deps in relaxPythonDeps were not found in '{requirements_txt}' file: {relax_python_deps}"
+
+        tmp.flush()
+        copyfile(tmp.name, requirements_txt)
+
+
+def get_and_parse_nix_env_var(env_var, default_value=""):
+    # nix converts true to 1, false to 0 and arrays to space-separated string
+    env = os.environ.get(env_var, default_value)
+    if env == "0":
+        return False
+    elif env == "1":
+        return True
+    else:
+        return env.split()
+
+
+def main():
+    # From glob documentation: https://docs.python.org/3/library/glob.html
+    # > Using the “**” pattern in large directory trees may consume an inordinate amount of time.
+    # Shouldn't be an issue for most Python projects, but if it is best is to set
+    # `requirementsTxt` to something specific for your project
+    requirements_txts = iglob(
+        os.environ.get("requirementsTxt", "**/requirements*.txt"), recursive=True
+    )
+    relax_python_deps = get_and_parse_nix_env_var("relaxPythonDeps")
+    remove_python_deps = get_and_parse_nix_env_var("removePythonDeps")
+
+    for requirements_txt in requirements_txts:
+        debug_msg(f"Fixing {requirements_txt} file")
+
+        fix_deps(requirements_txt, relax_python_deps, remove_python_deps)
+
+        debug_msg(f"Resulting {requirements_txt} file:")
+        if NIX_DEBUG:
+            with open(requirements_txt, mode="r") as f:
+                print(f.read(), file=sys.stderr)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8b82b424f29..3ec4cff6a53c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -123,6 +123,7 @@ in {
     pythonRemoveTestsDirHook
     setuptoolsBuildHook
     setuptoolsCheckHook
+    setuptoolsDepsVersionsHook
     venvShellHook
     wheelUnpackHook;
 
