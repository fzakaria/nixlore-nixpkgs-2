From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wip
Date: Sun, 04 Sep 2022 11:48:48 +0000
Message-ID: <189714.patch.2527a27eb214@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714/commits/2527a27eb2149967b0c8c06f0db2bab379f07d6b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md                  | 15 +++++
 pkgs/build-support/make-phase/default.nix     | 56 +++++++++++++++++++
 pkgs/build-support/trivial-builders.nix       |  5 +-
 .../interpreters/python/hooks/default.nix     |  3 -
 .../python/hooks/make-phase/default.nix       | 48 ----------------
 pkgs/test/default.nix                         |  2 +
 pkgs/test/stdenv-phases/default.nix           | 32 +++++++++++
 7 files changed, 108 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/build-support/make-phase/default.nix
 delete mode 100644 pkgs/development/interpreters/python/hooks/make-phase/default.nix
 create mode 100644 pkgs/test/stdenv-phases/default.nix

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 93351ce1bdb3..5dd524877b1a 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -377,6 +377,8 @@ See also the section about [`passthru.tests`](#var-meta-tests).
 
 This generic command invokes a number of *phases*. Package builds are split into phases to make it easier to override specific parts of the build (e.g., unpacking the sources or installing the binaries).
 
+Phases are topologically sorted. With the `addPhase` and `addPhases` functions it is possible to define the relative ordering of phases. This also makes it possible to add new phases at any position in the build.
+
 Each phase can be overridden in its entirety either by setting the environment variable `namePhase` to a string containing some shell commands to be executed, or by redefining the shell function `namePhase`. The former is convenient to override a phase from the derivation, while the latter is convenient from a build script. However, typically one only wants to *add* some commands to a phase, e.g. by defining `postInstall` or `preFixup`, as skipping some of the default actions may have unexpected consequences. The default script for each phase is defined in the file `pkgs/stdenv/generic/setup.sh`.
 
 When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don't use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.
@@ -387,6 +389,19 @@ While inside an interactive `nix-shell`, if you wanted to run all phases in the
 
 There are a number of variables that control what phases are executed and in what order:
 
+#### Functions affecting phase control
+{#functions-affecting-phase-control}
+
+##### `addPhase`
+
+The `addPhase` function allows one to define the order between two phases. It takes two arguments, each the name of a phase, where the first corresponds to the phase that needs to be run before the second.
+
+##### `addPhases`
+
+The `addPhase` function allows one to define the order between multiple phases. It takes an array of phase names as argument. Phases are to be executed in the given order with the first phase executed before all others.
+
+Note that the topological sorting may cause additional phases to be inserted in before, after, or in between.
+
 #### Variables affecting phase control {#variables-affecting-phase-control}
 
 ##### `phases` {#var-stdenv-phases}
diff --git a/pkgs/build-support/make-phase/default.nix b/pkgs/build-support/make-phase/default.nix
new file mode 100644
index 000000000000..5cd9690b0041
--- /dev/null
+++ b/pkgs/build-support/make-phase/default.nix
@@ -0,0 +1,56 @@
+# `makePhase`
+#
+# This functions allows one to define a phase declaratively.
+
+{ lib
+, makeSetupHook
+}:
+
+
+{ name
+, function
+, requires ? []
+, before ? []
+, after ? []
+, disabledWhen ? [ ]
+, replaces ? null
+, makeSetupHookAttrs ? {}
+} @ attrs:
+
+let
+
+  before_ = lib.concatMapStringsSep ";" (phase: "addPhase ${phase} ${name}") before;
+  after_ = lib.concatMapStringsSep ";" (phase: "addPhase ${name} ${phase}") after;
+
+  disabled_ = attribute: ''
+    if []
+  '';
+
+  disabledWhen_ = lib.concatMapStringsSep ";" (attr: "[ -z \"${attr}- \"]");
+
+  script = ''
+    echo "Sourcing the script defining ${name}".
+
+    ${name} () {
+      # TODO runHook
+      ${function}
+      # TODO runHook
+    }
+
+  ${before_}
+  ${after_}
+
+  '' + lib.optionalString (replaces != null) ''
+    echo "Substituting ${replaces} with ${name}".
+    ${replaces}=${name}
+  '' + ''
+  echo "Finished sourcing the script defining ${name}".
+  '';
+
+in makeSetupHook (makeSetupHookAttrs // {
+  inherit name;
+  deps = requires ++ (makeSetupHookAttrs.deps or []);
+  passthru = {
+    inherit script;
+  };
+}) script
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e73cb9c5decb..f8779f6eea1d 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -526,10 +526,10 @@ rec {
    *                 meta.platforms = lib.platforms.linux;
    *               } ./myscript.sh;
    */
-  makeSetupHook = { name ? "hook", deps ? [], substitutions ? {}, meta ? {} }: script:
+  makeSetupHook = { name ? "hook", deps ? [], substitutions ? {}, meta ? {}, passthru ? {} }: script:
     runCommand name
       (substitutions // {
-        inherit meta;
+        inherit meta passthru;
         strictDeps = true;
       })
       (''
@@ -541,6 +541,7 @@ rec {
         substituteAll ${script} $out/nix-support/setup-hook
       '');
 
+  makePhase = import ./make-phase { inherit lib makeSetupHook; };
 
   # Write the references (i.e. the runtime dependencies in the Nix store) of `path' to a file.
 
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index fcf1f26f6a3e..5d605b240ad8 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -15,9 +15,6 @@ let
   pythonSitePackages = python.sitePackages;
   pythonCheckInterpreter = python.interpreter;
   setuppy = ../run_setup.py;
-
-  makePhase = callPackage make-phase { };
-
 in rec {
 
   condaInstallHook = callPackage ({ gnutar, lbzip2 }:
diff --git a/pkgs/development/interpreters/python/hooks/make-phase/default.nix b/pkgs/development/interpreters/python/hooks/make-phase/default.nix
deleted file mode 100644
index 61099a8ea156..000000000000
--- a/pkgs/development/interpreters/python/hooks/make-phase/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ makeSetupHook
-}:
-
-
-{ name
-, function
-, requires ? []
-, before ? []
-, after ? []
-, disabledWhen ? [ ]
-, replaces ? null
-, makeSetupHookAttrs ? {}
-} @ attrs:
-
-let
-
-  before_ = lib.concatMapStringsSep ";" (phase: "addPhase ${phase} ${name}");
-  after_ = lib.concatMapStringsSep ";" (phase: "addPhase ${name} ${phase}");
-
-  disabled_ = attribute: ''
-    if []
-  '';
-
-  disabledWhen_ = lib.concatMapStringsSep ";" (attr: "[ -z \"${attr}- \"]");
-
-  script = ''
-    echo "Sourcing the script defining ${name}".
-
-    ${name} () {
-      # TODO runHook
-      ${function}
-      # TODO runHook
-    }
-
-  ${before_}
-  ${after_}
-
-  '' + lib.optionalString (replaces != null) ''
-    echo "Substituting ${replaces} with ${name}".
-    ${replaces}=${name}
-  '' + ''
-  echo "Finished sourcing the script defining ${name}".
-  '';
-
-in makeSetupHook (makeSetupHookAttrs // {
-  inherit name;
-  deps = requires ++ makeSetupHookAttrs.deps;
-}) script
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 82975efb5917..fd921d90c4e8 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -22,6 +22,8 @@ with pkgs;
   cc-wrapper-libcxx-9 = callPackage ./cc-wrapper { stdenv = llvmPackages_9.libcxxStdenv; };
   stdenv-inputs = callPackage ./stdenv-inputs { };
 
+  stdenv-phases = callPackage ./stdenv-phases { };
+
   config = callPackage ./config.nix { };
 
   haskell = callPackage ./haskell { };
diff --git a/pkgs/test/stdenv-phases/default.nix b/pkgs/test/stdenv-phases/default.nix
new file mode 100644
index 000000000000..e94875357c94
--- /dev/null
+++ b/pkgs/test/stdenv-phases/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, makePhase
+
+
+}:
+
+let
+  hook = makePhase {
+    name = "myphase";
+    function = ''
+      export myphase_done=1
+    '';
+  };
+
+in stdenv.mkDerivation {
+  name = "test-addPhase";
+
+  nativeBuildInputs = [
+    hook
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir $out
+  '';
+
+  passthru = {
+    inherit hook;
+  };
+
+}
