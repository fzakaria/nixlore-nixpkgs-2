From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytestCheckHook: experiment with patching binary entrypoints to solve circular imports with native extensions
Date: Sat, 16 Sep 2023 20:30:02 +0000
Message-ID: <255530.patch.b8f7a2ad7888@nixpkgs.nixlore.dev>
In-Reply-To: <255530@nixpkgs.nixlore.dev>
References: <255530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255530/commits/b8f7a2ad7888adf6ca38955edb98f9369defa6ff
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../interpreters/python/hooks/default.nix     |  5 +--
 .../python/hooks/pytest-check-hook.sh         | 32 +++++++++++++++++--
 2 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 306c33a91fdd..22e57dff402a 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -91,12 +91,13 @@ in {
       inherit (pythonForBuild.pkgs) installer;
     };
 
-  pytestCheckHook = callPackage ({ makePythonHook, pytest }:
+  pytestCheckHook = callPackage ({ makePythonHook, pytest, which }:
     makePythonHook {
       name = "pytest-check-hook";
-      propagatedBuildInputs = [ pytest ];
+      propagatedBuildInputs = [ pytest which ];
       substitutions = {
         inherit pythonCheckInterpreter;
+        pytestPython = pytest.pythonModule;
       };
     } ./pytest-check-hook.sh) {};
 
diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f888292..0b27cc9d7c80 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -27,12 +27,38 @@ function _pytestComputeDisabledTestsString () {
     echo "$result"
 }
 
+function pytestBinaryPatchPhase() {
+    # This patch of code is necessary because `python -m pytest` is known to
+    # create circular import errors in libraries that have native extensions
+    # such as libraries with Cython modules
+    #
+    # The problem of calling pytest directly is that not necessarily the pytest
+    # command will use the @pythonCheckInterpreter@ python so we copy, patch
+    # and add the pytest binary before all others using PATH prepend
+    echo "Executing pytestBinaryPatchPhase"
+    local actualEntrypoint=$(which pytest)
+    local pytestBinaryDirectory=$(mktemp -d)
+
+    PATH="$pytestBinaryDirectory:$PATH"
+
+    if (( "${NIX_DEBUG:-0}" >= 1 )); then
+        echo "pytestBinaryPatchPhase: actualEntrypoint: $actualEntrypoint"
+        echo "pytestBinaryPatchPhase: originalPythonInterpreterBin: $originalPythonInterpreterBin"
+        echo "pytestBinaryPatchPhase: pytestBinaryDirectory: $pytestBinaryDirectory"
+        echo "pytestBinaryPatchPhase: patched PATH: $PATH"
+        echo "pytestBinaryPatchPhase: which pytest: $(which pytest)"
+    fi
+    install -m 755 "$(dirname $actualEntrypoint)"/* $pytestBinaryDirectory
+    substituteInPlace "$pytestBinaryDirectory"/* \
+        --replace "@pytestPython@" "$(dirname "$(dirname "@pythonCheckInterpreter@")")"
+}
+
 function pytestCheckPhase() {
     echo "Executing pytestCheckPhase"
     runHook preCheck
 
     # Compose arguments
-    args=" -m pytest"
+    args=""
     if [ -n "$disabledTests" ]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""
@@ -50,7 +76,7 @@ function pytestCheckPhase() {
       args+=" --ignore=\"$path\""
     done
     args+=" ${pytestFlagsArray[@]}"
-    eval "@pythonCheckInterpreter@ $args"
+    eval "pytest $args"
 
     runHook postCheck
     echo "Finished executing pytestCheckPhase"
@@ -58,7 +84,7 @@ function pytestCheckPhase() {
 
 if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
     echo "Using pytestCheckPhase"
-    preDistPhases+=" pytestCheckPhase"
+    preDistPhases+=" pytestBinaryPatchPhase pytestCheckPhase"
 
     # It's almost always the case that setuptoolsCheckPhase should not be ran
     # when the pytestCheckHook is being ran
