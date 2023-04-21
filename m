From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] WIP: add depsBuildHost depsHostTarget
Date: Fri, 21 Apr 2023 20:19:50 +0000
Message-ID: <227502.patch.5d9959cd30e5@nixpkgs.nixlore.dev>
In-Reply-To: <227502@nixpkgs.nixlore.dev>
References: <227502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227502/commits/5d9959cd30e5f94b3e351771758f8d4405b55ed7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix                |  8 ++++----
 pkgs/stdenv/cross/default.nix           |  5 +++--
 pkgs/stdenv/generic/builder.sh          |  4 ++--
 pkgs/stdenv/generic/default.nix         | 13 ++++++++-----
 pkgs/stdenv/generic/make-derivation.nix | 25 +++++++++++++++++--------
 pkgs/stdenv/generic/setup.sh            | 16 ++++++++++++----
 6 files changed, 46 insertions(+), 25 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 0c5645e5a487..414ac8d3c488 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -39,7 +39,7 @@ rec {
   # Used to override packages in stdenv like Make.  Should not be used
   # for other dependencies.
   overrideInStdenv = stdenv: pkgs:
-    stdenv.override (prev: { allowedRequisites = null; extraBuildInputs = (prev.extraBuildInputs or []) ++ pkgs; });
+    stdenv.override (prev: { allowedRequisites = null; extraDepsHostTarget = (prev.extraDepsHostTarget or []) ++ pkgs; });
 
 
   # Override the setup script of stdenv.  Useful for testing new
@@ -68,7 +68,7 @@ rec {
           ];
       }));
     } // lib.optionalAttrs (stdenv0.hostPlatform.libc == "libc") {
-      extraBuildInputs = (old.extraBuildInputs or []) ++ [
+      extraDepsHostTarget = (old.extraDepsHostTarget or []) ++ [
         pkgs.glibc.static
       ];
     });
@@ -93,8 +93,8 @@ rec {
   # Best effort static binaries. Will still be linked to libSystem,
   # but more portable than Nix store binaries.
   makeStaticDarwin = stdenv: stdenv.override (old: {
-    # extraBuildInputs are dropped in cross.nix, but darwin still needs them
-    extraBuildInputs = [ pkgs.buildPackages.darwin.CF ];
+    # extraDepsHostTarget are dropped in cross.nix, but darwin still needs them
+    extraDepsHostTarget = [ pkgs.buildPackages.darwin.CF ];
     mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
       NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "")
         + lib.optionalString (stdenv.cc.isGNU or false) " -static-libgcc";
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index bf410ec0a684..394bc68f2e30 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -52,7 +52,8 @@ in lib.init bootStages ++ [
       # Prior overrides are surely not valid as packages built with this run on
       # a different platform, and so are disabled.
       overrides = _: _: {};
-      extraBuildInputs = [ ] # Old ones run on wrong platform
+      extraBuildInputs = [ ]; # Old ones run on wrong platform
+      extraDepsHostTarget = [ ] # Old ones run on wrong platform
          ++ lib.optionals hostPlatform.isDarwin [ buildPackages.targetPackages.darwin.apple_sdk.frameworks.CoreFoundation ]
          ;
       allowedRequisites = null;
@@ -75,7 +76,7 @@ in lib.init bootStages ++ [
              then buildPackages.llvmPackages.clangUseLLVM
            else buildPackages.gcc;
 
-      extraNativeBuildInputs = old.extraNativeBuildInputs
+      extraDepsBuildHost = old.extraDepsBuildHost
         ++ lib.optionals
              (hostPlatform.isLinux && !buildPlatform.isLinux)
              [ buildPackages.patchelf ]
diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 2d8d784982a8..7f2c85c5c02a 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -9,8 +9,8 @@ mkdir $out
 {
     echo "export SHELL=$shell"
     echo "initialPath=\"$initialPath\""
-    echo "defaultNativeBuildInputs=\"$defaultNativeBuildInputs\""
-    echo "defaultBuildInputs=\"$defaultBuildInputs\""
+    echo "defaultDepsBuildHost=\"$defaultDepsBuildHost\""
+    echo "defaultDepsHostTarget=\"$defaultDepsHostTarget\""
     echo "$preHook"
     cat "$setup"
 } > "$out/setup"
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..c51216348bb5 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -21,6 +21,8 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
 
 , extraNativeBuildInputs ? []
 , extraBuildInputs ? []
+, extraDepsBuildHost ? []
+, extraDepsHostTarget ? []
 , __stdenvImpureHostDeps ? []
 , __extraImpureHostDeps ? []
 , stdenvSandboxProfile ? ""
@@ -56,7 +58,7 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
 }:
 
 let
-  defaultNativeBuildInputs = extraNativeBuildInputs ++
+  defaultDepsBuildHost = extraDepsBuildHost ++ extraNativeBuildInputs ++
     [
       ../../build-support/setup-hooks/audit-tmpdir.sh
       ../../build-support/setup-hooks/compress-man-pages.sh
@@ -73,7 +75,7 @@ let
       ../../build-support/setup-hooks/strip.sh
     ] ++ lib.optionals hasCC [ cc ];
 
-  defaultBuildInputs = extraBuildInputs;
+  defaultDepsHostTarget = extraDepsHostTarget ++ extraBuildInputs;
 
   stdenv = (stdenv-overridable argsStdenv);
 
@@ -82,7 +84,7 @@ let
     derivation (
     lib.optionalAttrs (allowedRequisites != null) {
       allowedRequisites = allowedRequisites
-        ++ defaultNativeBuildInputs ++ defaultBuildInputs;
+        ++ defaultDepsBuildHost ++ defaultDepsHostTarget;
     }
     // lib.optionalAttrs config.contentAddressedByDefault {
       __contentAddressed = true;
@@ -124,7 +126,7 @@ let
       ;
 
       inherit initialPath shell
-        defaultNativeBuildInputs defaultBuildInputs;
+        defaultDepsBuildHost defaultDepsHostTarget;
     }
     // lib.optionalAttrs buildPlatform.isDarwin {
       __sandboxProfile = stdenvSandboxProfile;
@@ -140,7 +142,8 @@ let
 
       inherit buildPlatform hostPlatform targetPlatform;
 
-      inherit extraNativeBuildInputs extraBuildInputs
+      inherit extraDepsBuildHost extraDepsHostTarget
+        extraNativeBuildInputs extraBuildInputs
         __extraImpureHostDeps extraSandboxProfile;
 
       # Utility flags to test the type of platform.
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6cb494d46e5f..d613d43c1963 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -91,6 +91,8 @@ let
 , depsBuildBuildPropagated          ? [] # -1 -> -1
 , nativeBuildInputs                 ? [] # -1 ->  0  N.B. Legacy name
 , propagatedNativeBuildInputs       ? [] # -1 ->  0  N.B. Legacy name
+, depsBuildHost                     ? [] # -1 ->  0
+, depsBuildHostPropagated           ? [] # -1 ->  0
 , depsBuildTarget                   ? [] # -1 ->  1
 , depsBuildTargetPropagated         ? [] # -1 ->  1
 
@@ -98,6 +100,8 @@ let
 , depsHostHostPropagated            ? [] #  0 ->  0
 , buildInputs                       ? [] #  0 ->  1  N.B. Legacy name
 , propagatedBuildInputs             ? [] #  0 ->  1  N.B. Legacy name
+, depsHostTarget                    ? [] #  0 ->  1  N.B.
+, depsHostTargetPropagated          ? [] #  0 ->  1  N.B.
 
 , depsTargetTarget                  ? [] #  1 ->  1
 , depsTargetTargetPropagated        ? [] #  1 ->  1
@@ -184,6 +188,7 @@ let
   noNonNativeDeps = builtins.length (depsBuildTarget ++ depsBuildTargetPropagated
                                   ++ depsHostHost ++ depsHostHostPropagated
                                   ++ buildInputs ++ propagatedBuildInputs
+                                  ++ depsBuildTarget ++ depsBuildTargetPropagated
                                   ++ depsTargetTarget ++ depsTargetTargetPropagated) == 0;
   dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenv.hasCC;
 
@@ -224,10 +229,10 @@ then abort ("mkDerivation was called with unsupported hardening flags: " + lib.g
 else let
   doCheck = doCheck';
   doInstallCheck = doInstallCheck';
-  buildInputs' = buildInputs
+  depsHostTarget' = depsHostTarget ++ buildInputs
          ++ lib.optionals doCheck checkInputs
          ++ lib.optionals doInstallCheck installCheckInputs;
-  nativeBuildInputs' = nativeBuildInputs
+  depsBuildHost' = depsBuildHost ++ nativeBuildInputs
          ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
          ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh
          ++ lib.optionals doCheck nativeCheckInputs
@@ -235,18 +240,18 @@ else let
 
   outputs = outputs';
 
-  references = nativeBuildInputs ++ buildInputs
-            ++ propagatedNativeBuildInputs ++ propagatedBuildInputs;
+  references = depsBuildHost ++ nativeBuildInputs ++ depsHostTarget ++ buildInputs
+            ++ depsBuildHostPropagated ++ propagatedNativeBuildInputs ++ depsHostTargetPropagated ++ propagatedBuildInputs;
 
   dependencies = map (map lib.chooseDevOutputs) [
     [
       (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
-      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs'))
+      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "depsBuildHost/nativeBuildInputs" depsBuildHost'))
       (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))
     ]
     [
       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
-      (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
+      (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "depsHostTarget/buildInputs" depsHostTarget'))
     ]
     [
       (map (drv: drv.__spliced.targetTarget or drv) (checkDependencyList "depsTargetTarget" depsTargetTarget))
@@ -255,12 +260,12 @@ else let
   propagatedDependencies = map (map lib.chooseDevOutputs) [
     [
       (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated))
-      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs))
+      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "depsBuildHostPropagated/propagatedNativeBuildInputs" (depsBuildHostPropagated ++ propagatedNativeBuildInputs)))
       (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated))
     ]
     [
       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
-      (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
+      (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "depsHostTargetPropagated/propagatedBuildInputs" (depsHostTargetPropagated ++ propagatedBuildInputs)))
     ]
     [
       (map (drv: drv.__spliced.targetTarget or drv) (checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated))
@@ -344,16 +349,20 @@ else let
 
       depsBuildBuild              = lib.elemAt (lib.elemAt dependencies 0) 0;
       nativeBuildInputs           = lib.elemAt (lib.elemAt dependencies 0) 1;
+      depsBuildHost               = lib.elemAt (lib.elemAt dependencies 0) 1;
       depsBuildTarget             = lib.elemAt (lib.elemAt dependencies 0) 2;
       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
+      depsHostTarget              = lib.elemAt (lib.elemAt dependencies 1) 1;
       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;
 
       depsBuildBuildPropagated    = lib.elemAt (lib.elemAt propagatedDependencies 0) 0;
       propagatedNativeBuildInputs = lib.elemAt (lib.elemAt propagatedDependencies 0) 1;
+      depsBuildHostPropagated     = lib.elemAt (lib.elemAt propagatedDependencies 0) 1;
       depsBuildTargetPropagated   = lib.elemAt (lib.elemAt propagatedDependencies 0) 2;
       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
+      depsHostTargetPropagated    = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;
 
       # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 734abb890c24..a845bc78fea3 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -611,10 +611,12 @@ findInputs() {
 
 # Make sure all are at least defined as empty
 : "${depsBuildBuild=}" "${depsBuildBuildPropagated=}"
-: "${nativeBuildInputs=}" "${propagatedNativeBuildInputs=}" "${defaultNativeBuildInputs=}"
+: "${nativeBuildInputs=}" "${propagatedNativeBuildInputs=}"
+: "${depsBuildHost=}" "${depsBuildHostPropagated=}" "${defaultDepsBuildHost=}"
 : "${depsBuildTarget=}" "${depsBuildTargetPropagated=}"
 : "${depsHostHost=}" "${depsHostHostPropagated=}"
-: "${buildInputs=}" "${propagatedBuildInputs=}" "${defaultBuildInputs=}"
+: "${buildInputs=}" "${propagatedBuildInputs=}"
+: "${depsHostTargetPropagated=}" "${depsHostTarget=}" "${defaultDepsHostTarget=}"
 : "${depsTargetTarget=}" "${depsTargetTargetPropagated=}"
 
 for pkg in ${depsBuildBuild[@]} ${depsBuildBuildPropagated[@]}; do
@@ -623,6 +625,9 @@ done
 for pkg in ${nativeBuildInputs[@]} ${propagatedNativeBuildInputs[@]}; do
     findInputs "$pkg" -1  0
 done
+for pkg in ${depsBuildHost[@]} ${depsBuildHostPropagated[@]}; do
+    findInputs "$pkg" -1  0
+done
 for pkg in ${depsBuildTarget[@]} ${depsBuildTargetPropagated[@]}; do
     findInputs "$pkg" -1  1
 done
@@ -632,14 +637,17 @@ done
 for pkg in ${buildInputs[@]} ${propagatedBuildInputs[@]} ; do
     findInputs "$pkg"  0  1
 done
+for pkg in ${depsHostTarget[@]} ${depsHostTargetPropagated[@]} ; do
+    findInputs "$pkg"  0  1
+done
 for pkg in ${depsTargetTarget[@]} ${depsTargetTargetPropagated[@]}; do
     findInputs "$pkg"  1  1
 done
 # Default inputs must be processed last
-for pkg in ${defaultNativeBuildInputs[@]}; do
+for pkg in ${defaultDepsBuildHost[@]}; do
     findInputs "$pkg" -1  0
 done
-for pkg in ${defaultBuildInputs[@]}; do
+for pkg in ${defaultDepsHostTarget[@]}; do
     findInputs "$pkg"  0  1
 done
 
