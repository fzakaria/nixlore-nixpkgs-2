From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 10:19:04 +0000
Message-ID: <124866.patch.3d367772956d@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866/commits/3d367772956d165d65a144be8ac36b6993f39fbf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix           | 10 ++++---
 lib/flake-utils.nix | 63 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 lib/flake-utils.nix

diff --git a/flake.nix b/flake.nix
index 5237cae86f18..f576aca5c22a 100644
--- a/flake.nix
+++ b/flake.nix
@@ -20,12 +20,14 @@
         "armv7l-linux"
         "aarch64-darwin"
       ];
-
-      forAllSystems = f: lib.genAttrs systems (system: f system);
-
     in
     {
       lib = lib.extend (final: prev: {
+        inherit (import ./lib/flake-utils.nix {
+          nixpkgs = self;
+          inherit systems;
+        }) mapSystem mapDefaultSystem;
+
         nixosSystem = { modules, ... } @ args:
           import ./nixos/lib/eval-config.nix (args // {
             modules =
@@ -72,7 +74,7 @@
         }).nixos.manual.x86_64-linux;
       };
 
-      legacyPackages = forAllSystems (system: import ./. { inherit system; });
+      legacyPackages = lib.genAttrs systems (system: import ./. { inherit system; });
 
       nixosModules = {
         notDetected = import ./nixos/modules/installer/scan/not-detected.nix;
diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
new file mode 100644
index 000000000000..7328e97334aa
--- /dev/null
+++ b/lib/flake-utils.nix
@@ -0,0 +1,63 @@
+{ nixpkgs, systems }:
+rec {
+  /* mapDefaultSystems using default supported systems
+     Usage in a nix flake:
+       {
+         description = "Flake demo";
+
+         inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
+
+         outputs = { self, nixpkgs }:
+           nixpkgs.lib.mapDefaultSystems (pkgs:
+             {
+               packages = {
+                 hello = pkgs.hello;
+               };
+               defaultPackage = self.packages.hello;
+             }
+           );
+       }
+
+     Type: mapDefaultSystems :: (attrset -> attrset) -> attrset
+
+     Example:
+       nixpkgs.lib.mapDefaultSystems (pkgs: {
+         defaultPackage = packages.hello;
+       })
+       => {
+         defaultPackage = {
+           aarch64-linux.hello = <<derivation /nix/store/...-hello-2.10.drv>>,
+           ...
+           x86_64-darwin.hello = <<derivation /nix/store/...-hello-2.10.drv>>,
+           x86_64-linux.hello = <<derivation /nix/store/...-hello-2.10.drv>>,
+         };
+       }
+  */
+  mapDefaultSystems = mapSystems systems;
+
+  /* Builds a map from <attr>=value to <attr>.<system>=value for each system.
+     See `mapDefaultSystems` for a full example
+
+     Type: mapSystems :: [string] -> (attrset -> attrset)
+
+     Example:
+       mapSystems ["x86_64-linux"] (pkgs: { hello = 42; })
+       => { hello = { x86_64-linux = 42; }; }
+  */
+  mapSystems = systems: f:
+    let
+      op = attrs: system:
+        let
+          pkgs = nixpkgs.legacyPackages.${system};
+          ret = f pkgs;
+          op = attrs: key:
+            attrs //
+            {
+              ${key} = (attrs.${key} or { }) // { ${system} = ret.${key}; };
+            }
+          ;
+        in
+        builtins.foldl' op attrs (builtins.attrNames ret);
+    in
+      builtins.foldl' op { } systems;
+}
