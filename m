From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonWrapExecutablesHook: wrap in a fixup phase
Date: Thu, 05 Nov 2020 17:48:28 +0000
Message-ID: <102949.patch.7d2b2d863078@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/7d2b2d8630789cbebe1ee279e71e9393fb45afb3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of requiring the user to always invoke `wrapPythonPrograms`
manually.
---
 pkgs/development/interpreters/python/hooks/default.nix |  6 ++++++
 .../python/hooks/python-wrap-executables-hook.sh       | 10 ++++++++++
 .../interpreters/python/mk-python-derivation.nix       |  8 ++------
 pkgs/top-level/python-packages.nix                     |  1 +
 4 files changed, 19 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 788b2fd098bc..a01bc66d487f 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -122,6 +122,12 @@ in rec {
       };
     } ./python-remove-tests-dir-hook.sh) {};
 
+  pythonWrapExecutablesHook = callPackage ({ wrapPython }:
+    makeSetupHook {
+      name = "python-wrap-hook.sh";
+      deps = [ wrapPython ];
+    } ./python-wrap-executables-hook.sh) {};
+
   setuptoolsBuildHook = callPackage ({ setuptools, wheel }:
     makeSetupHook {
       name = "setuptools-setup-hook";
diff --git a/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh b/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh
new file mode 100644
index 000000000000..2ebbb0e583b7
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh
@@ -0,0 +1,10 @@
+# Wrap (and patch) Python executables
+
+pythonWrapExecutablesPhase() {
+    wrapPythonPrograms
+}
+
+if [ -z "${dontUsePythonWrapExecutables-}" ]; then
+    echo "Using pythonWrapExecutablesPhase"
+    preFixupPhases+=" pythonWrapExecutablesPhase"
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c3be76790ebd..6cd8a83eb279 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -3,7 +3,6 @@
 { lib
 , config
 , python
-, wrapPython
 , unzip
 , ensureNewerSourcesForZipFilesHook
 # Whether the derivation provides a Python module or not.
@@ -20,6 +19,7 @@
 , pythonRecompileBytecodeHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
+, pythonWrapExecutablesHook
 , setuptoolsBuildHook
 , setuptoolsCheckHook
 , wheelUnpackHook
@@ -111,10 +111,10 @@ let
 
     nativeBuildInputs = [
       python
-      wrapPython
       ensureNewerSourcesForZipFilesHook  # move to wheel installer (pip) or builder (setuptools, flit, ...)?
       pythonRecompileBytecodeHook  # Remove when solved https://github.com/NixOS/nixpkgs/issues/81441
       pythonRemoveTestsDirHook
+      pythonWrapExecutablesHook
     ] ++ lib.optionals catchConflicts [
       setuptools pythonCatchConflictsHook
     ] ++ lib.optionals removeBinBytecode [
@@ -160,10 +160,6 @@ let
       setuptoolsCheckHook
     ] ++ checkInputs;
 
-    postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
-      wrapPythonPrograms
-    '' + attrs.postFixup or '''';
-
     # Python packages built through cross-compilation are always for the host platform.
     disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5af5fc0fabc0..f7348bab2afa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -121,6 +121,7 @@ in {
     pythonRecompileBytecodeHook
     pythonRemoveBinBytecodeHook
     pythonRemoveTestsDirHook
+    pythonWrapExecutablesHook
     setuptoolsBuildHook
     setuptoolsCheckHook
     venvShellHook
