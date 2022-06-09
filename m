From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mkPythonDerivation: add relaxDeps option, enable it by default
Date: Thu, 09 Jun 2022 17:35:25 +0000
Message-ID: <177062.patch.e97551185004@nixpkgs.nixlore.dev>
In-Reply-To: <177062@nixpkgs.nixlore.dev>
References: <177062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177062/commits/e975511850040b24dff4412d70507c8564ed4584
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will add `pythonRelaxDepsHook` to all formats that builds wheel
inside `mkPythonDerivation`, so it is not necessary to add it manually
to `nativeBuildInputs` anymore.

Should be safe, since the hook itself is modified to not do anything in
case of `pythonRelaxDeps` or `pythonRemoveDeps` is unset.
---
 doc/languages-frameworks/python.section.md    |  7 +++---
 .../python/hooks/python-relax-deps-hook.sh    | 22 +++++++++++--------
 .../python/mk-python-derivation.nix           |  9 ++++++++
 3 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 3211ae616a1c..ba7df6345000 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -687,7 +687,6 @@ pkg3>=1.0,<=2.0
 we can do:
 
 ```
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRelaxDeps = [ "pkg1" "pkg3" ];
   pythonRemoveDeps = [ "pkg2" ];
 ```
@@ -703,7 +702,6 @@ Another option is to pass `true`, that will relax/remove all dependencies, for
 example:
 
 ```
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
   pythonRelaxDeps = true;
 ```
 
@@ -972,7 +970,7 @@ following are specific to `buildPythonPackage`:
 * `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
   variable in wrapped programs.
 * `format ? "setuptools"`: Format of the source. Valid options are
-  `"setuptools"`, `"pyproject"`, `"flit"`, `"wheel"`, and `"other"`.
+  `"setuptools"`, `"pyproject"`, `"flit"`, `"wheel"`, `"egg"`, and `"other"`.
   `"setuptools"` is for when the source has a `setup.py` and `setuptools` is
   used to build a wheel, `flit`, in case `flit` should be used to build a wheel,
   and `wheel` in case a wheel is provided. Use `other` when a custom
@@ -995,6 +993,9 @@ following are specific to `buildPythonPackage`:
 * `postShellHook`: Hook to execute commands after `shellHook`.
 * `removeBinByteCode ? true`: Remove bytecode from `/bin`. Bytecode is only
   created when the filenames end with `.py`.
+* `relaxDeps ? !(builtins.elem format [ "egg" "other" ])`: Relax Python
+  dependencies restrictions for packages build in wheel format. See the
+  dedicated (section)[#using-pythonrelaxdepshook] for more information.
 * `setupPyGlobalFlags ? []`: List of flags passed to `setup.py` command.
 * `setupPyBuildFlags ? []`: List of flags passed to `setup.py build_ext` command.
 
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 1c515ea92139..566e997f348e 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -4,12 +4,10 @@
 #
 # Example usage in a derivation:
 #
-#   { …, pythonPackages, … }:
+#   { … }:
 #
 #   pythonPackages.buildPythonPackage {
 #     …
-#     nativeBuildInputs = [ pythonPackages.pythonRelaxDepsHook ];
-#
 #     # This will relax the dependency restrictions
 #     # e.g.: abc>1,<=2 -> abc
 #     pythonRelaxDeps = [ "abc" ];
@@ -23,12 +21,18 @@
 #     …
 #   }
 
+_runHook() {
+    # Check if either the env variables are empty or set to 0 (false)
+    return [[ -z "${pythonRelaxDeps:-}" ]] \
+        || [[ "$pythonRelaxDeps" == 0 ]] \
+        || [[ -z "${pythonRemoveDeps:-}" ]] \
+        || [[ "$pythonRemoveDeps" == 0 ]]
+}
+
 _pythonRelaxDeps() {
     local -r metadata_file="$1"
 
-    if [[ -z "${pythonRelaxDeps:-}" ]] || [[ "$pythonRelaxDeps" == 0 ]]; then
-        return
-    elif [[ "$pythonRelaxDeps" == 1 ]]; then
+    if [[ "$pythonRelaxDeps" == 1 ]]; then
         sed -i "$metadata_file" -r \
             -e 's/(Requires-Dist: \S*) \(.*\)/\1/'
     else
@@ -42,9 +46,7 @@ _pythonRelaxDeps() {
 _pythonRemoveDeps() {
     local -r metadata_file="$1"
 
-    if [[ -z "${pythonRemoveDeps:-}" ]] || [[ "$pythonRemoveDeps" == 0 ]]; then
-        return
-    elif [[ "$pythonRemoveDeps" == 1 ]]; then
+    if [[ "$pythonRemoveDeps" == 1 ]]; then
         sed -i "$metadata_file" \
             -e '/Requires-Dist:.*/d'
     else
@@ -57,6 +59,8 @@ _pythonRemoveDeps() {
 }
 
 pythonRelaxDepsHook() {
+    _runHook || return 0
+
     pushd dist
 
     # See https://peps.python.org/pep-0491/#escaping-and-unicode
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4917b167046e..138e51476306 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -19,6 +19,7 @@
 , pythonNamespacesHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
+, pythonRelaxDepsHook
 , setuptoolsBuildHook
 , setuptoolsCheckHook
 , wheelUnpackHook
@@ -78,6 +79,12 @@
 # However, some packages do provide executables with extensions, and thus bytecode is generated.
 , removeBinBytecode ? true
 
+# Relax Python dependencies version.
+# This works by modifying the METADATA inside wheel, so it only works for
+# formats that builds a wheel
+# See `pythonRelaxDeps` and `pythonRemoveDeps` for its usage
+, relaxDeps ? !(builtins.elem format [ "egg" "other" ])
+
 # Several package formats are supported.
 # "setuptools" : Install a common setuptools/distutils based package. This builds a wheel.
 # "wheel" : Install from a pre-compiled wheel.
@@ -124,6 +131,8 @@ let
       setuptools pythonCatchConflictsHook
     ] ++ lib.optionals removeBinBytecode [
       pythonRemoveBinBytecodeHook
+    ] ++ lib.optionals relaxDeps [
+      pythonRelaxDepsHook
     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
       unzip
     ] ++ lib.optionals (format == "setuptools") [
