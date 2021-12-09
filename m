From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] maintainers: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:55 +0000
Message-ID: <149892.patch.d4f4070ff722@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/d4f4070ff7221987b18b8d6ddcab30430a8947c0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-hydra-by-maintainer.nix | 2 +-
 maintainers/scripts/eval-release.nix              | 2 +-
 maintainers/scripts/find-tarballs.nix             | 2 +-
 maintainers/scripts/update.nix                    | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 326aae47f8c5..71ba08cfda90 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -29,7 +29,7 @@ let
     );
 
   packages = packagesWith
-    (name: pkg:
+    (_name: pkg:
       (
         if builtins.hasAttr "meta" pkg && builtins.hasAttr "maintainers" pkg.meta
         then
diff --git a/maintainers/scripts/eval-release.nix b/maintainers/scripts/eval-release.nix
index bb9572cbc795..875471ee9dfa 100644
--- a/maintainers/scripts/eval-release.nix
+++ b/maintainers/scripts/eval-release.nix
@@ -4,7 +4,7 @@
 with import ../../lib;
 
 let
-  trace = if builtins.getEnv "VERBOSE" == "1" then builtins.trace else (x: y: y);
+  trace = if builtins.getEnv "VERBOSE" == "1" then builtins.trace else (_x: y: y);
 
   rel = removeAttrs (import ../../pkgs/top-level/release.nix { }) [ "tarball" "unstable" "xbursttools" ];
 
diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 990185bbb3bc..507a029aa74c 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -37,7 +37,7 @@ let
   keyDrv = drv: if canEval drv.drvPath then { key = drv.drvPath; value = drv; } else { };
 
   immediateDependenciesOf = drv:
-    concatLists (mapAttrsToList (n: v: derivationsIn v) (removeAttrs drv (["meta" "passthru"] ++ optionals (drv?passthru) (attrNames drv.passthru))));
+    concatLists (mapAttrsToList (_n: v: derivationsIn v) (removeAttrs drv (["meta" "passthru"] ++ optionals (drv?passthru) (attrNames drv.passthru))));
 
   derivationsIn = x:
     if !canEval x then []
diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index 1a2f06c73a2c..72357658392d 100755
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -85,7 +85,7 @@ let
         else
           builtins.getAttr maintainer' lib.maintainers;
     in
-      packagesWithUpdateScriptMatchingPredicate (path: pkg:
+      packagesWithUpdateScriptMatchingPredicate (_path: pkg:
                          (if builtins.hasAttr "maintainers" pkg.meta
                            then (if builtins.isList pkg.meta.maintainers
                                    then builtins.elem maintainer pkg.meta.maintainers
@@ -105,7 +105,7 @@ let
       if pathContent == null then
         builtins.throw "Attribute path `${path}` does not exist."
       else
-        packagesWithPath prefix (path: pkg: builtins.hasAttr "updateScript" pkg)
+        packagesWithPath prefix (_path: pkg: builtins.hasAttr "updateScript" pkg)
                        pathContent;
 
   /* Find a package under `path` in `pkgs` and require that it has an updateScript.
