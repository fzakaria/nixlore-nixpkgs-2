From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] TODO Python
Date: Thu, 05 Nov 2020 17:48:32 +0000
Message-ID: <102949.patch.63395d4d63d6@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/63395d4d63d6b3d4ebec57a89dc67d74038e7a1e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First need to switch from propagatedBuildInputs to requiredPythonModules.
---
 .../development/interpreters/python/hooks/default.nix |  3 ++-
 .../python/hooks/python-patch-executables-hook.sh     | 11 +++++++++++
 .../python/hooks/python-wrap-executables-hook.sh      | 11 +++++++++--
 3 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index a01bc66d487f..b77912850121 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -4,6 +4,7 @@
 , callPackage
 , makeSetupHook
 , makeWrapper
+, wrapAppsHook
 , disabledIf
 , isPy3k
 , ensureNewerSourcesForZipFilesHook
@@ -125,7 +126,7 @@ in rec {
   pythonWrapExecutablesHook = callPackage ({ wrapPython }:
     makeSetupHook {
       name = "python-wrap-hook.sh";
-      deps = [ wrapPython ];
+      deps = [ wrapPython wrapAppsHook ];
     } ./python-wrap-executables-hook.sh) {};
 
   setuptoolsBuildHook = callPackage ({ setuptools, wheel }:
diff --git a/pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh b/pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh
new file mode 100644
index 000000000000..f32e449f16e4
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-patch-executables-hook.sh
@@ -0,0 +1,11 @@
+# # Patch Python executables
+
+# pythonPatchExecutablesPhase() {
+
+# }
+
+
+# if [ -z "${dontUsePythonPatchExecutables}" ]; then
+#     echo "Using pythonPatchExecutablesPhase"
+#     pythonPatchExecutablesPhase()
+# fi
diff --git a/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh b/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh
index 2ebbb0e583b7..b2c9b031af95 100644
--- a/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-wrap-executables-hook.sh
@@ -1,7 +1,14 @@
-# Wrap (and patch) Python executables
+# shellcheck shell=bash
+appsWrapperArgs=()
+pythonWrapperArgs=()
+
+
 
 pythonWrapExecutablesPhase() {
-    wrapPythonPrograms
+    # The $pythonPath variable may be passed in 
+    # from the buildPythonPackage function.
+    buildPythonPath "$out $pythonPath"
+    pythonWrapperArgs+=(--set PYTHONPATH )
 }
 
 if [ -z "${dontUsePythonWrapExecutables-}" ]; then
