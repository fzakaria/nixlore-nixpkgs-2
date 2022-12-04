From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] stdenv.mkDerivation: check that depsBuildX are executable on the build system
Date: Sun, 04 Dec 2022 01:23:55 +0000
Message-ID: <204387.patch.f4e5fc29e7e5@nixpkgs.nixlore.dev>
In-Reply-To: <204387@nixpkgs.nixlore.dev>
References: <204387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204387/commits/f4e5fc29e7e5a7d0c1cef9a1838c20c995cb323b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> pkgsCross.aarch64-multiplatform.keybinder.nativeBuildInputs
[ «derivation /nix/store/sxxk0g9gd18w9r28gbfx8wl65sr8liwm-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2.drv» «derivation /nix/store/ldbs4pw57hy3szqfh8ycskrgywpaahqs-autoconf-2.71.drv» trace: warning: automake-aarch64-unknown-linux-gnu-1.11.6 in keybinder's nativeBuildInputs not executable on build
«derivation /nix/store/yj8vj3gbd78scrj4xjmdx4rm5p87dyb9-automake-aarch64-unknown-linux-gnu-1.11.6.drv» ]
```
---
 pkgs/stdenv/generic/make-derivation.nix | 55 +++++++++++++++++++------
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a0c2f13d3a14..7255f2ec9e15 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -195,6 +195,37 @@ let
         if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
         else if lib.isList dep then checkDependencyList' ([ index ] ++ positions) name dep
         else throw "Dependency is not of a valid type: ${lib.concatMapStrings (ix: "element ${toString ix} of ") ([index] ++ positions)}${name} for ${attrs.name or attrs.pname}");
+
+      checkExecutableOnBuild = listName: dep:
+        if (lib.isDerivation dep && dep ? stdenv) then
+          if (stdenv.buildPlatform.canExecute dep.stdenv.hostPlatform)
+          then dep
+          else lib.warn "${dep.name} in ${attrs.name or attrs.pname}'s ${listName} not executable on build" dep
+        else dep;
+
+      nameToSplicedName = {
+        depsBuildBuild = "buildBuild";
+        nativeBuildInputs = "buildHost";
+        depsBuildTarget = "buildTarget";
+
+        depsHostHost = "hostHost";
+        buildInputs = "hostTarget";
+        depsTargetTarget = "targetTarget";
+
+        depsBuildBuildPropagated = "buildBuild";
+        propagatedNativeBuildInputs = "buildHost";
+        depsBuildTargetPropagated = "buildTarget";
+
+        depsHostHostPropagated = "hostHost";
+        propagatedBuildInputs = "hostTarget";
+        depsTargetTargetPropagated = "targetTarget";
+      };
+
+      checkDepListAndChooseSpliced = itemsSupposedToBeExecutable: listName: list:
+        map (dep: if itemsSupposedToBeExecutable then checkExecutableOnBuild listName dep else dep)
+          (map (drv: drv.__spliced.${nameToSplicedName.${listName}} or drv) (checkDependencyList listName list))
+      ;
+
     in
     if builtins.length erroneousHardeningFlags != 0
     then
@@ -214,34 +245,34 @@ let
 
         dependencies = map (map lib.chooseDevOutputs) [
           [
-            (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
-            (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs
+            (checkDepListAndChooseSpliced true "depsBuildBuild" depsBuildBuild)
+            (checkDepListAndChooseSpliced true "nativeBuildInputs" (nativeBuildInputs
               ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
               ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh
               ++ lib.optionals doCheck checkInputs
               ++ lib.optionals doInstallCheck' installCheckInputs))
-            (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))
+            (checkDepListAndChooseSpliced true "depsBuildTarget" depsBuildTarget)
           ]
           [
-            (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
-            (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs))
+            (checkDepListAndChooseSpliced false "depsHostHost" depsHostHost)
+            (checkDepListAndChooseSpliced false "buildInputs" buildInputs)
           ]
           [
-            (map (drv: drv.__spliced.targetTarget or drv) (checkDependencyList "depsTargetTarget" depsTargetTarget))
+            (checkDepListAndChooseSpliced false "depsTargetTarget" depsTargetTarget)
           ]
         ];
         propagatedDependencies = map (map lib.chooseDevOutputs) [
           [
-            (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuildPropagated" depsBuildBuildPropagated))
-            (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "propagatedNativeBuildInputs" propagatedNativeBuildInputs))
-            (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTargetPropagated" depsBuildTargetPropagated))
+            (checkDepListAndChooseSpliced true "depsBuildBuildPropagated" depsBuildBuildPropagated)
+            (checkDepListAndChooseSpliced true "propagatedNativeBuildInputs" propagatedNativeBuildInputs)
+            (checkDepListAndChooseSpliced true "depsBuildTargetPropagated" depsBuildTargetPropagated)
           ]
           [
-            (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
-            (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
+            (checkDepListAndChooseSpliced false "depsHostHostPropagated" depsHostHostPropagated)
+            (checkDepListAndChooseSpliced false "propagatedBuildInputs" propagatedBuildInputs)
           ]
           [
-            (map (drv: drv.__spliced.targetTarget or drv) (checkDependencyList "depsTargetTargetPropagated" depsTargetTargetPropagated))
+            (checkDepListAndChooseSpliced false "depsTargetTargetPropagated" depsTargetTargetPropagated)
           ]
         ];
 
