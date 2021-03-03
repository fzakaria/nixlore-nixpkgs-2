From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross: buildPythonPackage broke with treewide makeWrapper change
Date: Wed, 03 Mar 2021 04:34:47 +0000
Message-ID: <114952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114952
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Evaluation breaks with cross-compilation and `buildPythonPackage`. Note that (#114902) changes nothing here.

**To Reproduce**

On: 0aeba64fb26e4defa0842a942757144659c6e29f
```
 $ env -i nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.libevdev 
```
**Expected behavior**
It at least evaluates and tries to build.

**Notify maintainers**
@Ericson2314 @matthewbauer  as cross-compilation buffs
@FRidh for python things, but just if it looks related to our python infra internals.

* * *

This is a regression coming from #112276.

Reverting e899331 fixes eval.

It *looks* like `targetPackages` gets *hella confused* somehow, here it is traced with some shenanigans:
```
trace: { __raw = true; recurseForDerivations = false; stdenv = { cc = <CODE>; }; }
```
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e42ed1a0a00..5aa6c6a123a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -517,7 +517,10 @@ in
 
   makeInitrd = callPackage ../build-support/kernel/make-initrd.nix; # Args intentionally left out
 
-  makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
+  makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = (
+    if targetPackages ? runtimeShell then targetPackages else
+    (builtins.trace targetPackages targetPackages)
+    ).runtimeShell; }; }
                               ../build-support/setup-hooks/make-wrapper.sh;
 
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
```
I would expect `targetPackages` to contain a bit more than a mostly empty `stdenv`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114952
