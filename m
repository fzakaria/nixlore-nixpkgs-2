From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 03 Nov 2020 11:05:28 +0000
Message-ID: <102613.patch.6f845f7622da@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/6f845f7622dab936ff76a7c340134a54decd724f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python programs look up their dependencies dynamically. To support this,
Python executables are wrapped and patched.

To find the dependencies to include when wrapping and patching, the
`wrapPythonPrograms` function would traverse the
`propagatedBuildInputs`. `propagatedBuildInputs` are dependencies that
need to be propagated during *build time*. While that is needed, we do
not want to have *all* propagated build inputs always as run-time
dependencies. Therefore, many derivations instead choose to set
`pythonPath`, which `wrapPythonPrograms` also considers.`pythonPath`,
however, is just an attribute that is not recursed into.

This commit implements `requiredPythonModules`, which was already set in
the `passthru` of Python packages for
`python.buildEnv`/`python.withPackages`. Now, it is also passed to the
builder, and `wrapPythonPrograms` will consider this environment
variable instead of `propagatedBuildInputs`. This change will thus
prevent unwanted bloat in wrappers. It also effectively replaces
`pythonPath`. Note we could have used `pythonPath` for this, but I want
to avoid that name because what we do is not exactly what `PYTHONPATH`
does.

Builders other than `buildPythonPackage` will typically need to pass
something like

requiredPythonModules = with python3.pkgs;
computeRequiredPythonModules [ sphinx ];

for run-time Python dependencies.

This change is a prerequisite to unifying how we deal with wrappers in
Nixpkgs. E.g., now we can look into a common method for dealing with
wrappers for Qt, Python and GApps without getting bloat from Python
packages.

TODO: update documentation

buildPython*: drop support for pythonPath

buildPythonPackage: add note regarding propagation

buildPython*: write requiredPythonModules to nix-support/

We would like to keep references to run-time dependencies. Before, this
was done with `propagatedBuildInputs` resulting in
`nix-support/propagated-build-inputs`.

This is also another step towards getting rid of `propagatedBuildInputs`.
---
 doc/languages-frameworks/python.section.md    | 26 ++++++++---------
 .../interpreters/python/hooks/default.nix     |  5 ++++
 ...thon-write-required-python-modules-hook.sh | 15 ++++++++++
 .../python/mk-python-derivation.nix           | 29 +++++++++++++++----
 pkgs/development/interpreters/python/wrap.sh  |  4 +--
 pkgs/top-level/python-packages.nix            |  4 +--
 6 files changed, 59 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-write-required-python-modules-hook.sh

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 59f7389b9ad3..0b624e52821c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -428,10 +428,10 @@ that we introduced with the `let` expression.
 
 Our example, `toolz`, does not have any dependencies on other Python packages or
 system libraries. According to the manual, `buildPythonPackage` uses the
-arguments `buildInputs` and `propagatedBuildInputs` to specify dependencies. If
+arguments `buildInputs` and `requiredPythonModules` to specify dependencies. If
 something is exclusively a build-time dependency, then the dependency should be
 included in `buildInputs`, but if it is (also) a runtime dependency, then it
-should be added to `propagatedBuildInputs`. Test dependencies are considered
+should be added to `requiredPythonModules`. Test dependencies are considered
 build-time dependencies and passed to `checkInputs`.
 
 The following example shows which arguments are given to `buildPythonPackage` in
@@ -450,7 +450,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest ];
-  propagatedBuildInputs = [ numpy multipledispatch dateutil ];
+  requiredPythonModules = [ numpy multipledispatch dateutil ];
 
   meta = with lib; {
     homepage = "https://github.com/ContinuumIO/datashape";
@@ -464,7 +464,7 @@ buildPythonPackage rec {
 We can see several runtime dependencies, `numpy`, `multipledispatch`, and
 `dateutil`. Furthermore, we have one `checkInputs`, i.e. `pytest`. `pytest` is a
 test runner and is only used during the `checkPhase` and is therefore not added
-to `propagatedBuildInputs`.
+to `requiredPythonModules`.
 
 In the previous case we had only dependencies on other Python packages to consider.
 Occasionally you have also system libraries to consider. E.g., `lxml` provides
@@ -518,7 +518,7 @@ buildPythonPackage rec {
 
   buildInputs = [ pkgs.fftw pkgs.fftwFloat pkgs.fftwLongDouble];
 
-  propagatedBuildInputs = [ numpy scipy ];
+  requiredPythonModules = [ numpy scipy ];
 
   # Tests cannot import pyfftw. pyfftw works fine though.
   doCheck = false;
@@ -671,9 +671,9 @@ mode is activated.
 
 In the following example we create a simple environment that has a Python 3.8
 version of our package in it, as well as its dependencies and other packages we
-like to have in the environment, all specified with `propagatedBuildInputs`.
+like to have in the environment, all specified with `requiredPythonModules`.
 Indeed, we can just add any package we like to have in our environment to
-`propagatedBuildInputs`.
+`requiredPythonModules`.
 
 ```nix
 with import <nixpkgs> {};
@@ -682,7 +682,7 @@ with python38Packages;
 buildPythonPackage rec {
   name = "mypackage";
   src = ./path/to/package/source;
-  propagatedBuildInputs = [ pytest numpy pkgs.libsndfile ];
+  requiredPythonModules = [ pytest numpy pkgs.libsndfile ];
 }
 ```
 
@@ -843,7 +843,7 @@ buildPythonPackage rec {
 
   checkInputs = [ hypothesis ];
   nativeBuildInputs = [ setuptools_scm ];
-  propagatedBuildInputs = [ attrs py setuptools six pluggy ];
+  requiredPythonModules = [ attrs py setuptools six pluggy ];
 
   meta = with lib; {
     maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
@@ -898,8 +898,6 @@ following are specific to `buildPythonPackage`:
 * `pipInstallFlags ? []`: A list of strings. Arguments to be passed to `pip
   install`. To pass options to `python setup.py install`, use
   `--install-option`. E.g., `pipInstallFlags=["--install-option='--cpp_implementation'"]`.
-* `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`. Packages
-  in `pythonPath` are not propagated (contrary to `propagatedBuildInputs`).
 * `preShellHook`: Hook to execute commands before `shellHook`.
 * `postShellHook`: Hook to execute commands after `shellHook`.
 * `removeBinByteCode ? true`: Remove bytecode from `/bin`. Bytecode is only
@@ -920,7 +918,7 @@ because their behaviour is different:
 * `checkInputs ? []`: Dependencies needed for running the `checkPhase`. These
   are added to `nativeBuildInputs` when `doCheck = true`. Items listed in
   `tests_require` go here.
-* `propagatedBuildInputs ? []`: Aside from propagating dependencies,
+* `requiredPythonModules ? []`: Aside from propagating dependencies,
   `buildPythonPackage` also injects code into and wraps executables with the
   paths included in this list. Items listed in `install_requires` go here.
 
@@ -980,7 +978,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "035w8gqql36zlan0xjrzz9j4lh9hs0qrsgnbyw07qs7lnkvbdv9x";
   };
 
-  propagatedBuildInputs = with python3Packages; [ tornado_4 python-daemon ];
+  requiredPythonModules = with python3Packages; [ tornado_4 python-daemon ];
 
   meta = with lib; {
     ...
@@ -1539,7 +1537,7 @@ configure alternatives](#sec-overlays-alternatives-blas-lapack)".
 In a `setup.py` or `setup.cfg` it is common to declare dependencies:
 
 * `setup_requires` corresponds to `nativeBuildInputs`
-* `install_requires` corresponds to `propagatedBuildInputs`
+* `install_requires` corresponds to `requiredPythonModules`
 * `tests_require` corresponds to `checkInputs`
 
 ## Contributing
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d14eb9cbb09d..7be65307262d 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -121,6 +121,11 @@ in rec {
       };
     } ./python-remove-tests-dir-hook.sh) {};
 
+  pythonWriteRequiredPythonModulesHook = callPackage ({ }:
+    makeSetupHook {
+      name = "python-write-required-python-modules-hook";
+    } ./python-write-required-python-modules-hook.sh) {};
+
   setuptoolsBuildHook = callPackage ({ setuptools, wheel }:
     makeSetupHook {
       name = "setuptools-setup-hook";
diff --git a/pkgs/development/interpreters/python/hooks/python-write-required-python-modules-hook.sh b/pkgs/development/interpreters/python/hooks/python-write-required-python-modules-hook.sh
new file mode 100644
index 000000000000..91b92fe1f5f4
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-write-required-python-modules-hook.sh
@@ -0,0 +1,15 @@
+# Setup hook for writing the Python run-time dependencies to a nix-support file
+echo "Sourcing python-write-required-python-modules-hook.sh"
+
+pythonWriteRequiredPythonModulesPhase () {
+    echo "Executing pythonWriteRequiredPythonModulesPhase"
+
+    mkdir -p $out/nix-support
+    echo ${requiredPythonModules-} > $out/nix-support/required-python-modules
+}
+
+# Yes its a bit long...
+if [ -z "${dontUsePythonWriteRequiredPythonModulesPhase-}" ]; then
+    echo "Using pythonWriteRequiredPythonModulesPhase"
+    preDistPhases+=" pythonWriteRequiredPythonModulesPhase"
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c3be76790ebd..631aadc1a406 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -8,6 +8,7 @@
 , ensureNewerSourcesForZipFilesHook
 # Whether the derivation provides a Python module or not.
 , toPythonModule
+, computeRequiredPythonModules
 , namePrefix
 , update-python-libraries
 , setuptools
@@ -20,6 +21,7 @@
 , pythonRecompileBytecodeHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
+, pythonWriteRequiredPythonModulesHook
 , setuptoolsBuildHook
 , setuptoolsCheckHook
 , wheelUnpackHook
@@ -44,8 +46,8 @@
 # C can import package A propagated by B
 , propagatedBuildInputs ? []
 
-# DEPRECATED: use propagatedBuildInputs
-, pythonPath ? []
+# Required Python modules
+, requiredPythonModules ? []
 
 # Enabled to detect some (native)BuildInputs mistakes
 , strictDeps ? true
@@ -103,8 +105,10 @@ else
 let
   inherit (python) stdenv;
 
+  requiredPythonModules_ = computeRequiredPythonModules requiredPythonModules;
+
   self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
-    "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
+    "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format" "requiredPythonModules"
   ]) // {
 
     name = namePrefix + name;
@@ -115,6 +119,7 @@ let
       ensureNewerSourcesForZipFilesHook  # move to wheel installer (pip) or builder (setuptools, flit, ...)?
       pythonRecompileBytecodeHook  # Remove when solved https://github.com/NixOS/nixpkgs/issues/81441
       pythonRemoveTestsDirHook
+      pythonWriteRequiredPythonModulesHook
     ] ++ lib.optionals catchConflicts [
       setuptools pythonCatchConflictsHook
     ] ++ lib.optionals removeBinBytecode [
@@ -141,9 +146,21 @@ let
       pythonNamespacesHook
     ] ++ nativeBuildInputs;
 
-    buildInputs = buildInputs ++ pythonPath;
-
-    propagatedBuildInputs = propagatedBuildInputs ++ [ python ];
+    inherit buildInputs;
+
+    # TODO: stop propagating Python and its packages?
+    # Python applications should not propagate Python with its dependencies.
+    # In principle, buildPythonApplication could stop using `propagatedBuildInputs`,
+    # however, it won't help in case `buildPythonPackage` is used with `toPythonApplication`.
+    # Note also, propagation is needed for e.g. `checkInputs` to find its dependencies.
+    #
+    # Probably the solution is to keep using propagation in case packages,
+    # and convert `buildPythonApplication` to first build the package, and then an environment
+    # using `python.buildEnv` https://github.com/NixOS/nixpkgs/pull/16672.
+    propagatedBuildInputs = propagatedBuildInputs ++ requiredPythonModules_;
+
+    # requiredPythonModules is also set
+    requiredPythonModules = requiredPythonModules_;
 
     inherit strictDeps;
 
diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
index f10ba003432b..8819f8628ca1 100644
--- a/pkgs/development/interpreters/python/wrap.sh
+++ b/pkgs/development/interpreters/python/wrap.sh
@@ -112,8 +112,8 @@ _addToPythonPath() {
     addToSearchPath program_PYTHONPATH $dir/@sitePackages@
     addToSearchPath program_PATH $dir/bin
 
-    # Inspect the propagated inputs (if they exist) and recur on them.
-    local prop="$dir/nix-support/propagated-build-inputs"
+    # Traverse the `required-python-modules and recurse on them
+    local prop="$dir/nix-support/required-python-modules"
     if [ -e $prop ]; then
         local new_path
         for new_path in $(cat $prop); do
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf4c1aa73136..449df9c195ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -78,8 +78,7 @@ let
       # Use passthru in order to prevent rebuilds when possible.
       passthru = (oldAttrs.passthru or {})// {
         pythonModule = python;
-        pythonPath = [ ]; # Deprecated, for compatibility.
-        requiredPythonModules = computeRequiredPythonModules drv.propagatedBuildInputs;
+        requiredPythonModules = computeRequiredPythonModules ([ drv ] ++ optionals (drv?requiredPythonModules) drv.requiredPythonModules);
       };
     });
 
@@ -121,6 +120,7 @@ in {
     pythonRecompileBytecodeHook
     pythonRemoveBinBytecodeHook
     pythonRemoveTestsDirHook
+    pythonWriteRequiredPythonModulesHook
     setuptoolsBuildHook
     setuptoolsCheckHook
     venvShellHook
