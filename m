From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nixosSystem: Remove deprecated arguments
Date: Sun, 06 Aug 2023 04:30:51 +0000
Message-ID: <247448.patch.0aacf8eb44b4@nixpkgs.nixlore.dev>
In-Reply-To: <247448@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448/commits/0aacf8eb44b4c08625fe854c6d1ba63e0476dc4a
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index d00530e143a9..092a06b9400e 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -19,14 +19,10 @@ evalConfigArgs@
   #     we can add modules that are included in specialisations, regardless
   #     of inheritParentConfig.
   baseModules ? import ../modules/module-list.nix
-, # !!! See comment about args in lib/modules.nix
-  extraArgs ? {}
 , # !!! See comment about args in lib/modules.nix
   specialArgs ? {}
 , modules
 , modulesLocation ? (builtins.unsafeGetAttrPos "modules" evalConfigArgs).file or null
-, # !!! See comment about check in lib/modules.nix
-  check ? true
 , prefix ? []
 , lib ? import ../../lib
 , extraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
@@ -62,22 +58,8 @@ let
 
   withWarnings = x:
     lib.warnIf (evalConfigArgs?pkgs) "Passing pkgs to lib.nixosSystem is deprecated. Please set nixpkgs.pkgs instead."
-    lib.warnIf (evalConfigArgs?extraArgs) "The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead."
-    lib.warnIf (evalConfigArgs?check) "The check argument to eval-config.nix is deprecated. Please set config._module.check instead."
     x;
 
-  legacyModules =
-    lib.optional (evalConfigArgs?extraArgs) {
-      config = {
-        _module.args = extraArgs;
-      };
-    }
-    ++ lib.optional (evalConfigArgs?check) {
-      config = {
-        _module.check = lib.mkDefault check;
-      };
-    };
-
   allUserModules =
     let
       # Add the invoking file (or specified modulesLocation) as error message location
@@ -88,7 +70,7 @@ let
         else
           map (lib.setDefaultModuleLocation modulesLocation) modules;
     in
-      locatedModules ++ legacyModules;
+      locatedModules;
 
   noUserModules = evalModulesMinimal ({
     inherit prefix specialArgs;
@@ -107,7 +89,6 @@ let
   nixosWithUserModules = noUserModules.extendModules { modules = allUserModules; };
 
   withExtraArgs = nixosSystem: nixosSystem // {
-    inherit extraArgs;
     inherit (nixosSystem._module.args) pkgs;
     extendModules = args: withExtraArgs (nixosSystem.extendModules args);
   };
