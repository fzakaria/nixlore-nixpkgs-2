From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/modules: Add declarationsWithLocation
Date: Thu, 29 Dec 2022 00:00:42 +0000
Message-ID: <208173.patch.a1082d5cb063@nixpkgs.nixlore.dev>
In-Reply-To: <208173@nixpkgs.nixlore.dev>
References: <208173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208173/commits/a1082d5cb06343c688619626242cdee5559011d0
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                   | 23 +++++++++++++++++------
 nixos/lib/eval-config-minimal.nix |  3 ++-
 nixos/lib/eval-config.nix         |  3 ++-
 3 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 4966619f6630..b62d7d429b0a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -48,6 +48,11 @@ let
   inherit (lib.strings)
     isConvertibleWithToString
     ;
+  mapAttrsLoc = f: set: mapAttrs
+    (name: val: f (builtins.unsafeGetAttrPos name set) name val)
+    set;
+
+  dontMapAttrsLoc = f: builtins.mapAttrs (f null);
 
   showDeclPrefix = loc: decl: prefix:
     " - option(s) with prefix `${showOption (loc ++ [prefix])}' in module `${decl._file}'";
@@ -78,6 +83,9 @@ let
                   # there's _module.args. If specialArgs.modulesPath is defined it will be
                   # used as the base path for disabledModules.
                   specialArgs ? {}
+                , # Whether to get declaration locations. This has some
+                  # performance cost to evaluation time.
+                  declarationLocations ? false
                 , # `class`:
                   # A nominal type for modules. When set and non-null, this adds a check to
                   # make sure that only compatible modules are imported.
@@ -93,6 +101,8 @@ let
         lib.warnIf (evalModulesArgs?check) "The check argument to evalModules is deprecated. Please set config._module.check instead."
         x;
 
+      maybeMapAttrsLoc = if declarationLocations then mapAttrsLoc else dontMapAttrsLoc;
+
       legacyModules =
         optional (evalModulesArgs?args) {
           config = {
@@ -231,7 +241,7 @@ let
           (specialArgs.modulesPath or "")
           (regularModules ++ [ internalModule ])
           ({ inherit lib options config specialArgs; } // specialArgs);
-        in mergeModules prefix (reverseList collected);
+        in mergeModules maybeMapAttrsLoc prefix (reverseList collected);
 
       options = merged.matchedOptions;
 
@@ -533,11 +543,11 @@ let
          ];
        }
   */
-  mergeModules = prefix: modules:
-    mergeModules' prefix modules
+  mergeModules = maybeMapAttrsLoc: prefix: modules:
+    mergeModules' maybeMapAttrsLoc prefix modules
       (concatMap (m: map (config: { file = m._file; inherit config; }) (pushDownProperties m.config)) modules);
 
-  mergeModules' = prefix: options: configs:
+  mergeModules' = maybeMapAttrsLoc: prefix: options: configs:
     let
       # an attrset 'name' => list of submodules that declare ‘name’.
       declsByName =
@@ -663,7 +673,7 @@ let
                   showRawDecls loc nonOptions
                 }"
           else
-            mergeModules' loc decls defns) declsByName;
+            mergeModules' maybeMapAttrsLoc loc decls defns) declsByName;
 
       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
 
@@ -730,9 +740,10 @@ let
             else res.options;
         in opt.options // res //
           { declarations = res.declarations ++ [opt._file];
+            declarationsWithLocations = res.declarationsWithLocations ++ [opt._loc];
             options = submodules;
           } // typeSet
-    ) { inherit loc; declarations = []; options = []; } opts;
+    ) { inherit loc; declarations = []; declarationsWithLocations = []; options = []; } opts;
 
   /* Merge all the definitions of an option to produce the final
      config value. */
diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
index 036389121973..f619210f75e7 100644
--- a/nixos/lib/eval-config-minimal.nix
+++ b/nixos/lib/eval-config-minimal.nix
@@ -31,13 +31,14 @@ let
     prefix ? [],
     modules ? [],
     specialArgs ? {},
+    declarationLocations ? false,
   }:
   # NOTE: Regular NixOS currently does use this function! Don't break it!
   #       Ideally we don't diverge, unless we learn that we should.
   #       In other words, only the public interface of nixos.evalModules
   #       is experimental.
   lib.evalModules {
-    inherit prefix modules;
+    inherit prefix modules declarationLocations;
     class = "nixos";
     specialArgs = {
       modulesPath = builtins.toString ../modules;
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 81a5ea1750de..3ef3ddd45ffe 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -32,6 +32,7 @@ evalConfigArgs@
 , lib ? import ../../lib
 , extraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                  in lib.optional (e != "") (import e)
+, declarationLocations ? false
 }:
 
 let pkgs_ = pkgs;
@@ -94,7 +95,7 @@ let
       locatedModules ++ legacyModules;
 
   noUserModules = evalModulesMinimal ({
-    inherit prefix specialArgs;
+    inherit prefix specialArgs declarationLocations;
     modules = baseModules ++ extraModules ++ [ pkgsModule modulesModule ];
   });
 
