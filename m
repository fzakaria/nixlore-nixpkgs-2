From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 06:35:40 +0000
Message-ID: <174239.patch.26e87ed44871@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239/commits/26e87ed448716fd5a245ad9bb9a2c8dfe0c11637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can lead to conflicts in python3.withPackages environments.
---
 .../interpreters/python/hooks/default.nix         |  8 ++++++++
 .../hooks/twisted-remove-dropin-cache-hook.sh     | 15 +++++++++++++++
 .../python-modules/twisted/default.nix            | 12 +++++-------
 pkgs/top-level/python-packages.nix                |  1 +
 4 files changed, 29 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/twisted-remove-dropin-cache-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 34c6a72662d7..f0a04b38b5d2 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -155,6 +155,14 @@ in rec {
       };
     } ./setuptools-build-hook.sh) {};
 
+  twistedRemoveDropinCacheHook = callPackage ({ }:
+    makeSetupHook {
+      name = "twisted-remove-dropin-cache-hook";
+      substitutions = {
+        inherit pythonSitePackages;
+      };
+    } ./twisted-remove-dropin-cache-hook.sh) { };
+
   setuptoolsCheckHook = callPackage ({ setuptools }:
     makeSetupHook {
       name = "setuptools-check-hook";
diff --git a/pkgs/development/interpreters/python/hooks/twisted-remove-dropin-cache-hook.sh b/pkgs/development/interpreters/python/hooks/twisted-remove-dropin-cache-hook.sh
new file mode 100644
index 000000000000..dac13cd1adfa
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/twisted-remove-dropin-cache-hook.sh
@@ -0,0 +1,15 @@
+# Setup hook for removing dropin.cache from the plugins folder
+echo "Sourcing twisted-remove-dropin-cache-hook.sh"
+
+# dropin.cache files are used to cache information about what plugins are
+# present in the directory which contains them. See
+# https://twistedmatrix.com/documents/current/core/howto/plugin.html#plugin-caching
+# They can lead to collisions in e.g. python3.withPackages environments.
+
+twistedRemoveDropinCachePhase () {
+    rm -f $out/@pythonSitePackages@/twisted/plugins/dropin.cache
+}
+
+if [ -z "${dontUseTwistedRemoveDropinCache-}" ]; then
+    preDistPhases+=" twistedRemoveDropinCachePhase"
+fi
diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index e02c81a42dfd..ea6ee2141933 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , fetchPypi
 , python
+, twistedRemoveDropinCacheHook
 , appdirs
 , attrs
 , automat
@@ -56,6 +57,10 @@ buildPythonPackage rec {
     sha256 = "sha256-oEeZD1ffrh4L0rffJSbU8W3NyEN3TcEIt4xS8qXxNoA=";
   };
 
+  propagatedNativeBuildInputs = [
+    twistedRemoveDropinCacheHook
+  ];
+
   propagatedBuildInputs = [
     attrs
     automat
@@ -106,13 +111,6 @@ buildPythonPackage rec {
       "ctypes.util.find_library(\"c\")" "'${stdenv.glibc.out}/lib/libc.so.6'"
   '';
 
-  # Generate Twisted's plug-in cache. Twisted users must do it as well. See
-  # http://twistedmatrix.com/documents/current/core/howto/plugin.html#auto3
-  # and http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=477103 for details.
-  postFixup = ''
-    $out/bin/twistd --help > /dev/null
-  '';
-
   checkInputs = [
     git
     glibcLocales
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02b38b79c0ce..c51f6d0320aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -125,6 +125,7 @@ in {
     pythonRemoveTestsDirHook
     setuptoolsBuildHook
     setuptoolsCheckHook
+    twistedRemoveDropinCacheHook
     venvShellHook
     wheelUnpackHook;
 
