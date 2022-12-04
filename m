From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tests.trivial-buildrs.references: move expression files into trivial-builders/test/references/
Date: Sun, 04 Dec 2022 11:40:27 +0000
Message-ID: <204462.patch.1f4e8f3fada8@nixpkgs.nixlore.dev>
In-Reply-To: <204462@nixpkgs.nixlore.dev>
References: <204462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204462/commits/1f4e8f3fada85595466bfe995e397a79a86b28d7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/test/default.nix         |   2 +-
 .../trivial-builders/test/references-test.sh  |  61 ---------
 .../trivial-builders/test/references.nix      | 123 ------------------
 .../test/references/default.nix               | 123 ++++++++++++++++++
 .../test/references/references-test.sh        |  61 +++++++++
 .../test/references/samples.nix               |  30 +++++
 .../trivial-builders/test/samples.nix         |  30 -----
 7 files changed, 215 insertions(+), 215 deletions(-)
 delete mode 100755 pkgs/build-support/trivial-builders/test/references-test.sh
 delete mode 100644 pkgs/build-support/trivial-builders/test/references.nix
 create mode 100644 pkgs/build-support/trivial-builders/test/references/default.nix
 create mode 100755 pkgs/build-support/trivial-builders/test/references/references-test.sh
 create mode 100644 pkgs/build-support/trivial-builders/test/references/samples.nix
 delete mode 100644 pkgs/build-support/trivial-builders/test/samples.nix

diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index 1863e6fbb85a..2b96426268e1 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -14,7 +14,7 @@
 { callPackage, lib, stdenv }:
 let
   inherit (lib) recurseIntoAttrs;
-  references = callPackage ./references.nix {};
+  references = callPackage ./references {};
 in
 recurseIntoAttrs {
   concat = callPackage ./concat-test.nix {};
diff --git a/pkgs/build-support/trivial-builders/test/references-test.sh b/pkgs/build-support/trivial-builders/test/references-test.sh
deleted file mode 100755
index 1b8f8e1504ec..000000000000
--- a/pkgs/build-support/trivial-builders/test/references-test.sh
+++ /dev/null
@@ -1,61 +0,0 @@
-#!/usr/bin/env bash
-
-# -------------------------------------------------------------------------- #
-#
-#                         trivial-builders test
-#
-# -------------------------------------------------------------------------- #
-#
-# Execute this build script directly (quick):
-#
-# * Classic
-#   $ NIX_PATH="nixpkgs=$PWD" nix-shell -p tests.trivial-builders.references.testScriptBin --run references-test
-#
-# * Flake-based
-#   $ nix run .#tests.trivial-builders.references.testScriptBin
-#
-# or in the build sandbox with a ~20s VM overhead:
-#
-# * Classic
-#   $ nix-build --no-out-link -A tests.trivial-builders.references
-#
-# * Flake-based
-#   $ nix build -L --no-link .#tests.trivial-builders.references
-#
-# -------------------------------------------------------------------------- #
-
-# strict bash
-set -euo pipefail
-
-# debug
-# set -x
-# PS4='+(${BASH_SOURCE}:${LINENO}): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }'
-
-cd "$(dirname "${BASH_SOURCE[0]}")"  # nixpkgs root
-
-  # Injected by Nix (to avoid evaluating in a derivation)
-  # turn them into arrays
-  # shellcheck disable=SC2206 # deliberately unquoted
-  declare -A samples=( @SAMPLES@ )
-  # shellcheck disable=SC2206 # deliberately unquoted
-  declare -A directRefs=( @DIRECT_REFS@ )
-  # shellcheck disable=SC2206 # deliberately unquoted
-  declare -A references=( @REFERENCES@ )
-
-echo >&2 Testing direct references...
-for i in "${!samples[@]}"; do
-  echo >&2 Checking "$i" "${samples[$i]}" "${directRefs[$i]}"
-  diff -U3 \
-    <(sort <"${directRefs[$i]}") \
-    <(nix-store -q --references "${samples[$i]}" | sort)
-done
-
-echo >&2 Testing closure...
-for i in "${!samples[@]}"; do
-  echo >&2 Checking "$i" "${samples[$i]}" "${references[$i]}"
-  diff -U3 \
-    <(sort <"${references[$i]}") \
-    <(nix-store -q --requisites "${samples[$i]}" | sort)
-done
-
-echo 'OK!'
diff --git a/pkgs/build-support/trivial-builders/test/references.nix b/pkgs/build-support/trivial-builders/test/references.nix
deleted file mode 100644
index 6b5e91b9a4e2..000000000000
--- a/pkgs/build-support/trivial-builders/test/references.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ lib
-, stdenvNoCC
-, testers
-, callPackage
-, writeText
-  # nativeBuildInputs
-, shellcheck-minimal
-  # Samples
-, samples ? cleanSamples (callPackage ./samples.nix { })
-  # Filter out the non-string-like attributes such as <pkg>.override added by
-  # callPackage.
-, cleanSamples ? lib.filterAttrs (n: lib.isStringLike)
-  # Test targets
-, writeDirectReferencesToFile
-, writeReferencesToFile
-}:
-
-# -------------------------------------------------------------------------- #
-#
-#                         trivial-builders test
-#
-# -------------------------------------------------------------------------- #
-#
-# Execute this build script directly (quick):
-#
-# * Classic
-#   $ NIX_PATH="nixpkgs=$PWD" nix-shell -p tests.trivial-builders.references.testScriptBin --run references-test
-#
-# * Flake-based
-#   $ nix run .#tests.trivial-builders.references.testScriptBin
-#
-# or in the build sandbox with a ~20s VM overhead:
-#
-# * Classic
-#   $ nix-build --no-out-link -A tests.trivial-builders.references
-#
-# * Flake-based
-#   $ nix build -L --no-link .#tests.trivial-builders.references
-#
-# -------------------------------------------------------------------------- #
-
-let
-  # Map each attribute to an element specification of Bash associative arrary
-  # and concatenate them with white spaces, to be used to define a
-  # one-line Bash associative array.
-  samplesToString = attrs:
-    lib.concatMapStringsSep " " (name: "[${name}]=${lib.escapeShellArg "${attrs.${name}}"}") (builtins.attrNames attrs);
-
-  references = lib.mapAttrs (n: v: writeReferencesToFile v) samples;
-  directReferences = lib.mapAttrs (n: v: writeDirectReferencesToFile v) samples;
-
-  testScriptBin = stdenvNoCC.mkDerivation (finalAttrs: {
-    name = "references-test";
-
-    src = ./references-test.sh;
-    dontUnpack = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p "$out/bin"
-      substitute "$src" "$out/bin/${finalAttrs.meta.mainProgram}" \
-        --replace "@SAMPLES@" ${lib.escapeShellArg (samplesToString samples)} \
-        --replace "@REFERENCES@" ${lib.escapeShellArg (samplesToString references)} \
-        --replace "@DIRECT_REFS@" ${lib.escapeShellArg (samplesToString directReferences)}
-      runHook postInstall
-      chmod +x "$out/bin/${finalAttrs.meta.mainProgram}"
-    '';
-
-    doInstallCheck = true;
-    nativeInstallCheckInputs = [
-      shellcheck-minimal
-    ];
-    installCheckPhase = ''
-      runHook preInstallCheck
-      shellcheck "$out/bin/${finalAttrs.meta.mainProgram}"
-      runHook postInstallCheck
-    '';
-
-    passthru = {
-      inherit
-        directReferences
-        references
-        samples
-        ;
-    };
-
-    meta = with lib; {
-      mainProgram = "references-test";
-    };
-  });
-in
-testers.nixosTest {
-  name = "nixpkgs-trivial-builders";
-  nodes.machine = { ... }: {
-    virtualisation.writableStore = true;
-
-    # Test runs without network, so we don't substitute and prepare our deps
-    nix.settings.substituters = lib.mkForce [ ];
-    environment.etc."pre-built-paths".source = writeText "pre-built-paths" (
-      builtins.toJSON [ testScriptBin ]
-    );
-  };
-  testScript =
-    ''
-      machine.succeed("""
-        ${lib.getExe testScriptBin} 2>/dev/console
-      """)
-    '';
-  passthru = {
-    inherit
-      directReferences
-      references
-      samples
-      testScriptBin
-      ;
-  };
-  meta = {
-    maintainers = with lib.maintainers; [
-      roberth
-    ];
-  };
-}
diff --git a/pkgs/build-support/trivial-builders/test/references/default.nix b/pkgs/build-support/trivial-builders/test/references/default.nix
new file mode 100644
index 000000000000..6b5e91b9a4e2
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/references/default.nix
@@ -0,0 +1,123 @@
+{ lib
+, stdenvNoCC
+, testers
+, callPackage
+, writeText
+  # nativeBuildInputs
+, shellcheck-minimal
+  # Samples
+, samples ? cleanSamples (callPackage ./samples.nix { })
+  # Filter out the non-string-like attributes such as <pkg>.override added by
+  # callPackage.
+, cleanSamples ? lib.filterAttrs (n: lib.isStringLike)
+  # Test targets
+, writeDirectReferencesToFile
+, writeReferencesToFile
+}:
+
+# -------------------------------------------------------------------------- #
+#
+#                         trivial-builders test
+#
+# -------------------------------------------------------------------------- #
+#
+# Execute this build script directly (quick):
+#
+# * Classic
+#   $ NIX_PATH="nixpkgs=$PWD" nix-shell -p tests.trivial-builders.references.testScriptBin --run references-test
+#
+# * Flake-based
+#   $ nix run .#tests.trivial-builders.references.testScriptBin
+#
+# or in the build sandbox with a ~20s VM overhead:
+#
+# * Classic
+#   $ nix-build --no-out-link -A tests.trivial-builders.references
+#
+# * Flake-based
+#   $ nix build -L --no-link .#tests.trivial-builders.references
+#
+# -------------------------------------------------------------------------- #
+
+let
+  # Map each attribute to an element specification of Bash associative arrary
+  # and concatenate them with white spaces, to be used to define a
+  # one-line Bash associative array.
+  samplesToString = attrs:
+    lib.concatMapStringsSep " " (name: "[${name}]=${lib.escapeShellArg "${attrs.${name}}"}") (builtins.attrNames attrs);
+
+  references = lib.mapAttrs (n: v: writeReferencesToFile v) samples;
+  directReferences = lib.mapAttrs (n: v: writeDirectReferencesToFile v) samples;
+
+  testScriptBin = stdenvNoCC.mkDerivation (finalAttrs: {
+    name = "references-test";
+
+    src = ./references-test.sh;
+    dontUnpack = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/bin"
+      substitute "$src" "$out/bin/${finalAttrs.meta.mainProgram}" \
+        --replace "@SAMPLES@" ${lib.escapeShellArg (samplesToString samples)} \
+        --replace "@REFERENCES@" ${lib.escapeShellArg (samplesToString references)} \
+        --replace "@DIRECT_REFS@" ${lib.escapeShellArg (samplesToString directReferences)}
+      runHook postInstall
+      chmod +x "$out/bin/${finalAttrs.meta.mainProgram}"
+    '';
+
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [
+      shellcheck-minimal
+    ];
+    installCheckPhase = ''
+      runHook preInstallCheck
+      shellcheck "$out/bin/${finalAttrs.meta.mainProgram}"
+      runHook postInstallCheck
+    '';
+
+    passthru = {
+      inherit
+        directReferences
+        references
+        samples
+        ;
+    };
+
+    meta = with lib; {
+      mainProgram = "references-test";
+    };
+  });
+in
+testers.nixosTest {
+  name = "nixpkgs-trivial-builders";
+  nodes.machine = { ... }: {
+    virtualisation.writableStore = true;
+
+    # Test runs without network, so we don't substitute and prepare our deps
+    nix.settings.substituters = lib.mkForce [ ];
+    environment.etc."pre-built-paths".source = writeText "pre-built-paths" (
+      builtins.toJSON [ testScriptBin ]
+    );
+  };
+  testScript =
+    ''
+      machine.succeed("""
+        ${lib.getExe testScriptBin} 2>/dev/console
+      """)
+    '';
+  passthru = {
+    inherit
+      directReferences
+      references
+      samples
+      testScriptBin
+      ;
+  };
+  meta = {
+    maintainers = with lib.maintainers; [
+      roberth
+    ];
+  };
+}
diff --git a/pkgs/build-support/trivial-builders/test/references/references-test.sh b/pkgs/build-support/trivial-builders/test/references/references-test.sh
new file mode 100755
index 000000000000..1b8f8e1504ec
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/references/references-test.sh
@@ -0,0 +1,61 @@
+#!/usr/bin/env bash
+
+# -------------------------------------------------------------------------- #
+#
+#                         trivial-builders test
+#
+# -------------------------------------------------------------------------- #
+#
+# Execute this build script directly (quick):
+#
+# * Classic
+#   $ NIX_PATH="nixpkgs=$PWD" nix-shell -p tests.trivial-builders.references.testScriptBin --run references-test
+#
+# * Flake-based
+#   $ nix run .#tests.trivial-builders.references.testScriptBin
+#
+# or in the build sandbox with a ~20s VM overhead:
+#
+# * Classic
+#   $ nix-build --no-out-link -A tests.trivial-builders.references
+#
+# * Flake-based
+#   $ nix build -L --no-link .#tests.trivial-builders.references
+#
+# -------------------------------------------------------------------------- #
+
+# strict bash
+set -euo pipefail
+
+# debug
+# set -x
+# PS4='+(${BASH_SOURCE}:${LINENO}): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }'
+
+cd "$(dirname "${BASH_SOURCE[0]}")"  # nixpkgs root
+
+  # Injected by Nix (to avoid evaluating in a derivation)
+  # turn them into arrays
+  # shellcheck disable=SC2206 # deliberately unquoted
+  declare -A samples=( @SAMPLES@ )
+  # shellcheck disable=SC2206 # deliberately unquoted
+  declare -A directRefs=( @DIRECT_REFS@ )
+  # shellcheck disable=SC2206 # deliberately unquoted
+  declare -A references=( @REFERENCES@ )
+
+echo >&2 Testing direct references...
+for i in "${!samples[@]}"; do
+  echo >&2 Checking "$i" "${samples[$i]}" "${directRefs[$i]}"
+  diff -U3 \
+    <(sort <"${directRefs[$i]}") \
+    <(nix-store -q --references "${samples[$i]}" | sort)
+done
+
+echo >&2 Testing closure...
+for i in "${!samples[@]}"; do
+  echo >&2 Checking "$i" "${samples[$i]}" "${references[$i]}"
+  diff -U3 \
+    <(sort <"${references[$i]}") \
+    <(nix-store -q --requisites "${samples[$i]}" | sort)
+done
+
+echo 'OK!'
diff --git a/pkgs/build-support/trivial-builders/test/references/samples.nix b/pkgs/build-support/trivial-builders/test/references/samples.nix
new file mode 100644
index 000000000000..3afb970c08ae
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/references/samples.nix
@@ -0,0 +1,30 @@
+{ lib
+, runCommand
+, writeText
+, emptyFile
+, emptyDirectory
+, figlet
+, hello
+, zlib
+}:
+{
+  inherit
+    figlet
+    hello
+    zlib
+    ;
+  zlib-dev = zlib.dev;
+  norefs = writeText "hi" "hello";
+  norefsDup = writeText "hi" "hello";
+  helloRef = writeText "hi" "hello ${hello}";
+  helloRefDup = writeText "hi" "hello ${hello}";
+  path = ./samples.nix;
+  pathLike.outPath = ./samples.nix;
+  helloFigletRef = writeText "hi" "hello ${hello} ${figlet}";
+  selfRef = runCommand "self-ref-1" { } "echo $out >$out";
+  selfRef2 = runCommand "self-ref-2" { } ''echo "${figlet}, $out" >$out'';
+  inherit
+    emptyFile
+    emptyDirectory
+    ;
+}
diff --git a/pkgs/build-support/trivial-builders/test/samples.nix b/pkgs/build-support/trivial-builders/test/samples.nix
deleted file mode 100644
index 3afb970c08ae..000000000000
--- a/pkgs/build-support/trivial-builders/test/samples.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, runCommand
-, writeText
-, emptyFile
-, emptyDirectory
-, figlet
-, hello
-, zlib
-}:
-{
-  inherit
-    figlet
-    hello
-    zlib
-    ;
-  zlib-dev = zlib.dev;
-  norefs = writeText "hi" "hello";
-  norefsDup = writeText "hi" "hello";
-  helloRef = writeText "hi" "hello ${hello}";
-  helloRefDup = writeText "hi" "hello ${hello}";
-  path = ./samples.nix;
-  pathLike.outPath = ./samples.nix;
-  helloFigletRef = writeText "hi" "hello ${hello} ${figlet}";
-  selfRef = runCommand "self-ref-1" { } "echo $out >$out";
-  selfRef2 = runCommand "self-ref-2" { } ''echo "${figlet}, $out" >$out'';
-  inherit
-    emptyFile
-    emptyDirectory
-    ;
-}
