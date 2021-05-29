From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flake-utils: transform all inputs not just nixpkgs
Date: Sat, 29 May 2021 10:19:05 +0000
Message-ID: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866/commits/6d6bc9f70b96079a4455126c883b54e329ba606e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix           |  3 +--
 lib/flake-utils.nix | 27 +++++++++++++++------------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/flake.nix b/flake.nix
index f576aca5c22a..e90fd396cff5 100644
--- a/flake.nix
+++ b/flake.nix
@@ -24,9 +24,8 @@
     {
       lib = lib.extend (final: prev: {
         inherit (import ./lib/flake-utils.nix {
-          nixpkgs = self;
           inherit systems;
-        }) mapSystem mapDefaultSystem;
+        }) mapSystems mapDefaultSystems;
 
         nixosSystem = { modules, ... } @ args:
           import ./nixos/lib/eval-config.nix (args // {
diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
index 7328e97334aa..40b1478c2cfd 100644
--- a/lib/flake-utils.nix
+++ b/lib/flake-utils.nix
@@ -1,4 +1,4 @@
-{ nixpkgs, systems }:
+{ systems }:
 rec {
   /* mapDefaultSystems using default supported systems
      Usage in a nix flake:
@@ -8,21 +8,21 @@ rec {
          inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
 
          outputs = { self, nixpkgs }:
-           nixpkgs.lib.mapDefaultSystems (pkgs:
+           nixpkgs.lib.mapDefaultSystems self.inputs (inputs:
              {
                packages = {
-                 hello = pkgs.hello;
+                 hello = inputs.nixpkgs.legacyPackages.hello;
                };
                defaultPackage = self.packages.hello;
              }
            );
        }
 
-     Type: mapDefaultSystems :: (attrset -> attrset) -> attrset
+     Type: mapDefaultSystems :: attrset -> (attrset -> attrset) -> attrset
 
      Example:
-       nixpkgs.lib.mapDefaultSystems (pkgs: {
-         defaultPackage = packages.hello;
+       nixpkgs.lib.mapDefaultSystems self.inputs (inputs: {
+         defaultPackage = inputs.nixpkgs.legacyPackages.hello;
        })
        => {
          defaultPackage = {
@@ -35,21 +35,24 @@ rec {
   */
   mapDefaultSystems = mapSystems systems;
 
-  /* Builds a map from <attr>=value to <attr>.<system>=value for each system.
+  /* Builds a map from <attr>=value to <attr>.<system>=value for each system,
+     while converting flake inputs from <attr>.<system>=value to <attr>=value
+
      See `mapDefaultSystems` for a full example
 
-     Type: mapSystems :: [string] -> (attrset -> attrset)
+     Type: mapSystems :: [string] -> attrset -> (attrset -> attrset)
 
      Example:
-       mapSystems ["x86_64-linux"] (pkgs: { hello = 42; })
+       mapSystems ["x86_64-linux"] self.inputs (inputs: { hello = 42; })
        => { hello = { x86_64-linux = 42; }; }
   */
-  mapSystems = systems: f:
+  mapSystems = systems: inputs: f:
     let
       op = attrs: system:
         let
-          pkgs = nixpkgs.legacyPackages.${system};
-          ret = f pkgs;
+          inputs' = builtins.mapAttrs (_: input: builtins.mapAttrs (_: attrs:
+            attrs.${system}) input) inputs;
+          ret = f inputs';
           op = attrs: key:
             attrs //
             {
