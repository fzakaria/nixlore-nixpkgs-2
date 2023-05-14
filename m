From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixosModules.noLegacyPkgs: init
Date: Sun, 14 May 2023 22:11:24 +0000
Message-ID: <231940.patch.44930c1d8f19@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/44930c1d8f19c1a1c70480dfb4352f9ae942ba13
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix                                     | 41 ++++++++++++-------
 .../manual/release-notes/rl-2311.section.md   | 14 +++++++
 nixos/modules/misc/nixpkgs/no-legacy.nix      | 39 ++++++++++++++++++
 nixos/modules/misc/nixpkgs/read-only.nix      |  1 +
 nixos/modules/misc/nixpkgs/test.nix           | 11 +++++
 5 files changed, 92 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/misc/nixpkgs/no-legacy.nix

diff --git a/flake.nix b/flake.nix
index f08f8ed3b6ee..961293b79fee 100644
--- a/flake.nix
+++ b/flake.nix
@@ -12,6 +12,20 @@
       lib = import ./lib;
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+
+      pkgsMemoizer = { pkgs, inputsSet, ... }:
+        let system = lib.systems.toLosslessStringMaybe inputsSet.hostPlatform.value.system;
+        in
+        if lib.attrNames inputsSet == [ "hostPlatform" ] && system != null
+        then
+          # As only hostPlatform matters in this invocation, we can save
+          # memory by sharing the Nixpkgs invocation.
+          # `pkgs` is never evaluated.
+          self.legacyPackages.${system}
+        else
+          # We let the module invoke Nixpkgs as usual.
+          pkgs;
+
     in
     {
       lib = lib.extend (final: prev: {
@@ -70,6 +84,18 @@
               }
         */
         readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
+
+        /*
+          Replaces the module for `nixpkgs.*` by a simpler module that can
+          reuse `legacyPackages`, but does not have any backwards compatibility,
+          so no `nixpkgs.*System`, etc.
+
+          Ignored when `readOnlyPkgs` is imported.
+         */
+        noLegacyPkgs = {
+          imports = [ ./nixos/modules/misc/nixpkgs/no-legacy.nix ];
+          nixpkgs._memoize = pkgsMemoizer;
+        };
       };
 
       modules = {
@@ -79,20 +105,7 @@
             imports = [
               ./pkgs/top-level/module/module.nix
             ];
-            config = {
-              _memoize = { pkgs, inputsSet, ... }:
-                let system = lib.systems.toLosslessStringMaybe inputsSet.hostPlatform.value.system;
-                in
-                if lib.attrNames inputsSet == [ "hostPlatform" ] && system != null
-                then
-                  # As only hostPlatform matters in this invocation, we can save
-                  # memory by sharing the Nixpkgs invocation.
-                  # `pkgs` is never evaluated.
-                  self.legacyPackages.${system}
-                else
-                  # We let the module invoke Nixpkgs as usual.
-                  pkgs;
-            };
+            config._memoize = pkgsMemoizer;
           };
         };
       };
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 7c38a7dd2ea6..5e213971c63d 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -85,6 +85,20 @@
 - The flake now exposes a module [`modules.generic.nixpkgs`](https://nixos.org/manual/nixpkgs/unstable/#sec-invoke-nixpkgs-by-module) for configuring and invoking Nixpkgs, to be used in new or existing module system applications.
   It is more efficient than a simple reimplementation, and it carries none of the NixOS legacy options.
 
+- Importable modules have been added for flakes users to optimize `pkgs` in NixOS.
+
+  - To reuse the `legacyPackages.*` instantiation of Nixpkgs *if applicable*, use.
+    ```nix
+    imports = [ nixpkgs.nixosModules.noLegacyPkgs ];
+    ```
+    Here, legacy refers to old `nixpkgs.*` options.
+
+  - If you want to be sure that a shared `pkgs` instance is reused, you may invoke Nixpkgs yourself and use `readOnlyPkgs`, which makes sure the other `nixpkgs.*` options are unset.
+    ```nix
+    imports = [ nixpkgs.nixosModules.readOnlyPkgs ];
+    nixpkgs.pkgs = ...;
+    ```
+
 - DocBook option documentation is no longer supported, all module documentation now uses markdown.
 
 - `services.fail2ban.jails` can now be configured with attribute sets defining settings and filters instead of lines. The stringed options `daemonConfig` and `extraSettings` have respectively been replaced by `daemonSettings` and `jails.DEFAULT.settings` which use attribute sets.
diff --git a/nixos/modules/misc/nixpkgs/no-legacy.nix b/nixos/modules/misc/nixpkgs/no-legacy.nix
new file mode 100644
index 000000000000..3558e7f07dc6
--- /dev/null
+++ b/nixos/modules/misc/nixpkgs/no-legacy.nix
@@ -0,0 +1,39 @@
+/*
+  A clean, [RFC 0078] style implementation of the NixOS `nixpkgs.*` module, which
+  is free of legacy options (as of 23.05).
+
+  [RFC 0078]: https://github.com/NixOS/rfcs/pull/78
+*/
+
+{ config, lib, ... }:
+
+{
+  disabledModules = [
+    # This replaces the traditional nixpkgs module
+    ../nixpkgs.nix
+  ];
+  options = {
+    nixpkgs = lib.mkOption {
+      description = lib.mdDoc ''
+        Options that configure the `pkgs` module argument.
+      '';
+      example = lib.literalExpression ''
+        nixpkgs = {
+          config.allowUnfree = true;
+          overlays = [
+            (final: prev: {
+              # Patch nixpkgs here
+            })
+          ];
+        };
+      '';
+      type = lib.types.submoduleWith {
+        shorthandOnlyDefinesConfig = true;
+        modules = [ ../../../../pkgs/top-level/module/module.nix ];
+      };
+    };
+  };
+  config = {
+    _module.args.pkgs = config.nixpkgs.pkgs;
+  };
+}
diff --git a/nixos/modules/misc/nixpkgs/read-only.nix b/nixos/modules/misc/nixpkgs/read-only.nix
index 2a783216a9d5..217db69a3932 100644
--- a/nixos/modules/misc/nixpkgs/read-only.nix
+++ b/nixos/modules/misc/nixpkgs/read-only.nix
@@ -19,6 +19,7 @@ in
 {
   disabledModules = [
     ../nixpkgs.nix
+    ./no-legacy.nix
   ];
   options = {
     nixpkgs = {
diff --git a/nixos/modules/misc/nixpkgs/test.nix b/nixos/modules/misc/nixpkgs/test.nix
index 0536cfc9624a..7fb686f44237 100644
--- a/nixos/modules/misc/nixpkgs/test.nix
+++ b/nixos/modules/misc/nixpkgs/test.nix
@@ -68,6 +68,11 @@ let
     nixpkgs.buildPlatform = "foo-linux"; # do in pkgs instead!
   };
 
+  noLegacy = evalMinimalConfig {
+    imports = [ ./no-legacy.nix ];
+    nixpkgs.hostPlatform = "aarch64-linux";
+  };
+
   throws = x: ! (builtins.tryEval x).success;
 
 in
@@ -124,5 +129,11 @@ lib.recurseIntoAttrs {
     assert !readOnly.options.nixpkgs?localSystem;
     assert !readOnly.options.nixpkgs?crossSystem;
 
+    assert noLegacy._module.args.pkgs.stdenv.hostPlatform.system == "aarch64-linux";
+    assert noLegacy._module.args.pkgs.stdenv.buildPlatform.system == "aarch64-linux";
+    assert lib.systems.equals noLegacy._module.args.pkgs.stdenv.hostPlatform withHost._module.args.pkgs.stdenv.hostPlatform;
+    assert lib.systems.equals noLegacy._module.args.pkgs.stdenv.buildPlatform withHost._module.args.pkgs.stdenv.buildPlatform;
+    assert noLegacy._module.args.pkgs.hello == withHost._module.args.pkgs.hello;
+
     pkgs.emptyFile;
 }
