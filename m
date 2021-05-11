From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: add output `wheel`
Date: Tue, 11 May 2021 12:08:22 +0000
Message-ID: <122573.patch.2637bbac6063@nixpkgs.nixlore.dev>
In-Reply-To: <122573@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573/commits/2637bbac6063cdfd792335811d3ec9a6e0b40e72
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/default.nix |  1 +
 .../interpreters/python/hooks/default.nix       |  5 +++++
 .../python/hooks/python-keep-wheel-hook.sh      | 17 +++++++++++++++++
 .../python/mk-python-derivation.nix             | 10 ++++++++++
 pkgs/top-level/python-packages.nix              |  1 +
 5 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-keep-wheel-hook.sh

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 5f13418aa588..6fb9eb2949da 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -53,6 +53,7 @@ with pkgs;
               pytestCheckHook
               pythonCatchConflictsHook
               pythonImportsCheckHook
+              pythonKeepWheelHook
               pythonNamespacesHook
               pythonRecompileBytecodeHook
               pythonRemoveBinBytecodeHook
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1a64c79232bc..1d6bc4e839df 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -46,6 +46,11 @@ in rec {
       };
     } ./flit-build-hook.sh) {};
 
+  pythonKeepWheelHook = callPackage ({}:
+    makeSetupHook {
+      name = "pythonKeepWheelHook";
+    } ./python-keep-wheel-hook.sh) {};
+
   pipBuildHook = callPackage ({ pip, wheel }:
     makeSetupHook {
       name = "pip-build-hook.sh";
diff --git a/pkgs/development/interpreters/python/hooks/python-keep-wheel-hook.sh b/pkgs/development/interpreters/python/hooks/python-keep-wheel-hook.sh
new file mode 100644
index 000000000000..56f4771580b5
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-keep-wheel-hook.sh
@@ -0,0 +1,17 @@
+# Setup hook for pip.
+echo "Sourcing pythonKeepWheelHook"
+
+pythonKeepWheelHook() {
+    echo "Executing pythonKeepWheelHook"
+
+    local target
+    target=${wheel:-$out/wheel}
+
+    mkdir -p $target
+    cp dist/*.whl $target/
+
+    echo "Finished executing pythonKeepWheelHook"
+}
+
+echo "Using pythonKeepWheelHook"
+postFixupHooks+=('pythonKeepWheelHook')
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index e9c769821d6f..b337bca23845 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -16,6 +16,7 @@
 , pipInstallHook
 , pythonCatchConflictsHook
 , pythonImportsCheckHook
+, pythonKeepWheelHook
 , pythonNamespacesHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
@@ -87,6 +88,10 @@
 # "other" : Provide your own buildPhase and installPhase.
 , format ? "setuptools"
 
+# whether to keep .whl files
+# If enabled the .whl files will be put in a separate output `wheel`
+, keepWheel ? true
+
 , meta ? {}
 
 , passthru ? {}
@@ -141,6 +146,8 @@ let
     ] ++ lib.optionals (python.pythonAtLeast "3.3") [
       # Optionally enforce PEP420 for python3
       pythonNamespacesHook
+    ] ++ lib.optionals keepWheel [
+      pythonKeepWheelHook
     ] ++ nativeBuildInputs;
 
     buildInputs = buildInputs ++ pythonPath;
@@ -169,10 +176,13 @@ let
     # Python packages built through cross-compilation are always for the host platform.
     disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
 
+    outputs = [ "out" ] ++ (lib.optionals keepWheel [ "wheel" ]);
+
     meta = {
       # default to python's platforms
       platforms = python.meta.platforms;
       isBuildPythonPackage = python.meta.platforms;
+      outputsToInstall = [ "out" ];
     } // meta;
   } // lib.optionalAttrs (attrs?checkPhase) {
     # If given use the specified checkPhase, otherwise use the setup hook.
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d75625019bf..b037e7562a4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -121,6 +121,7 @@ in {
     pytestCheckHook
     pythonCatchConflictsHook
     pythonImportsCheckHook
+    pythonKeepWheelHook
     pythonNamespacesHook
     pythonRecompileBytecodeHook
     pythonRemoveBinBytecodeHook
