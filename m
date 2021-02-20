From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.buildVenv: build a venv with Python
Date: Sat, 20 Feb 2021 13:56:17 +0000
Message-ID: <113780.patch.ccd9093262d9@nixpkgs.nixlore.dev>
In-Reply-To: <113780@nixpkgs.nixlore.dev>
References: <113780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113780/commits/ccd9093262d95a6ac61fa7ade0bdf3217bf31f55
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function behaves like `withPackages`, however, it installs wheels
using `python3 -m venv`.

The following example installs the Nixpkgs pip and pytest in a venv:

    nix-build -E "((import ./. {}).python3.pkgs.buildVenv(ps: with ps; [ pip pytest ]))"
---
 .../python/builders/build-venv.nix            | 50 +++++++++++++++++++
 .../interpreters/python/default.nix           |  1 +
 .../interpreters/python/hooks/default.nix     |  5 ++
 .../python/hooks/python-move-wheel-hook.sh    | 11 ++++
 .../python/mk-python-derivation.nix           |  7 +++
 pkgs/top-level/python-packages.nix            |  3 ++
 6 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/builders/build-venv.nix
 create mode 100644 pkgs/development/interpreters/python/hooks/python-move-wheel-hook.sh

diff --git a/pkgs/development/interpreters/python/builders/build-venv.nix b/pkgs/development/interpreters/python/builders/build-venv.nix
new file mode 100644
index 000000000000..22f8397a297b
--- /dev/null
+++ b/pkgs/development/interpreters/python/builders/build-venv.nix
@@ -0,0 +1,50 @@
+# Function to build a `venv`.
+
+{ stdenv
+, lib
+, pythonPackages
+, symlinkJoin
+, runCommand
+}:
+
+f:
+
+let
+  packages = lib.remove python (pythonPackages.requiredPythonModules (f pythonPackages));
+
+  paths = lib.concatStringsSep " " (map (pkg: (lib.getOutput "wheel" pkg)) packages);
+
+  wheelsEnv = runCommand "wheels-cache" { } ''
+    mkdir -p $out/dist
+    cd $out/dist
+    for path in ${paths}; do
+      echo $path
+      if [ -d "$path/dist" ]; then
+        for file in "$path/dist/*.whl"; do
+          ln -s $file .
+        done
+      fi
+    done
+  '';
+
+  python = pythonPackages.python;
+
+  # Assume pname corresponds to the project name. This should be the case.
+  names = lib.concatStringsSep " " (map (pkg: pkg.pname) packages);
+
+in stdenv.mkDerivation {
+  name = "${python.pname}-venv";
+
+  dontUnpack = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    ${python.interpreter} -m venv $out
+    export PATH="$out/bin:$PATH"
+    pip install --find-links ${wheelsEnv}/dist --no-index ${names}
+  '';
+
+  passthru.wheels = wheelsEnv;
+
+}
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d6030a4bf1d7..c1afcc5388f2 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -53,6 +53,7 @@ with pkgs;
               pytestCheckHook
               pythonCatchConflictsHook
               pythonImportsCheckHook
+              pythonMoveWheelHook
               pythonNamespacesHook
               pythonRecompileBytecodeHook
               pythonRemoveBinBytecodeHook
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1a64c79232bc..01760ff4149e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -91,6 +91,11 @@ in rec {
       };
     } ./python-imports-check-hook.sh) {};
 
+  pythonMoveWheelHook = callPackage ({}:
+    makeSetupHook {
+      name = "python-move-wheel-hook.sh";
+    } ./python-move-wheel-hook.sh) {};
+
   pythonNamespacesHook = callPackage ({}:
     makeSetupHook {
       name = "python-namespaces-hook.sh";
diff --git a/pkgs/development/interpreters/python/hooks/python-move-wheel-hook.sh b/pkgs/development/interpreters/python/hooks/python-move-wheel-hook.sh
new file mode 100644
index 000000000000..c0d732065f77
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-move-wheel-hook.sh
@@ -0,0 +1,11 @@
+# Setup hook for moving wheel to an output.
+echo "Sourcing python-move-wheel-hook.sh"
+
+pythonMoveWheelPhase () {
+    mkdir -p "$wheel"
+    mv dist/ $wheel
+}
+
+if [ -z "${dontUsePythonMoveWheel-}" ]; then
+    preDistPhases+=" pythonMoveWheelPhase"
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 175454ea0559..1ebcb7e34f97 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -16,6 +16,7 @@
 , pipInstallHook
 , pythonCatchConflictsHook
 , pythonImportsCheckHook
+, pythonMoveWheelHook
 , pythonNamespacesHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
@@ -114,6 +115,7 @@ let
       python
       wrapPython
       ensureNewerSourcesForZipFilesHook  # move to wheel installer (pip) or builder (setuptools, flit, ...)?
+      pythonMoveWheelHook
       pythonRemoveTestsDirHook
     ] ++ lib.optionals catchConflicts [
       setuptools pythonCatchConflictsHook
@@ -167,6 +169,11 @@ let
     # Python packages built through cross-compilation are always for the host platform.
     disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
 
+    outputs = [
+      "out"
+      "wheel"
+    ];
+
     meta = {
       # default to python's platforms
       platforms = python.meta.platforms;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e9824fe9016..c60b9f4aa6bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -115,6 +115,7 @@ in {
     pytestCheckHook
     pythonCatchConflictsHook
     pythonImportsCheckHook
+    pythonMoveWheelHook
     pythonNamespacesHook
     pythonRecompileBytecodeHook
     pythonRemoveBinBytecodeHook
@@ -131,6 +132,8 @@ in {
   # Dont take pythonPackages from "global" pkgs scope to avoid mixing python versions
   pythonPackages = self;
 
+  buildVenv = callPackage ../development/interpreters/python/builders/build-venv.nix { };
+
   # specials
 
   recursivePthLoader = callPackage ../development/python-modules/recursive-pth-loader { };
