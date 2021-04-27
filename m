From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Add overrides to unit derivations
Date: Tue, 27 Apr 2021 19:42:34 +0000
Message-ID: <120925.patch.a3c4c5698f36@nixpkgs.nixlore.dev>
In-Reply-To: <120925@nixpkgs.nixlore.dev>
References: <120925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120925/commits/a3c4c5698f36ad48f042b9f8dde514326dbdf2d9
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one might be a bit of a corner case but it really makes your life
easier when you need something like this. Basically, it allows adding
overrides to the derivation of unit files.

We have two use cases, both are related to out-of tree work. The first
is an out-of-tree AppArmor module that attaches profiles to the literal
unit files and loads them on activation. The second one is an override
to gitlab-runner which is needed since we run it in a really
non-standard way. It essentially removes the `+` from the ExecStartPre
line. This would not have been as easy without this module we already
had laying around. Maybe it will be of use for other people and use
cases as well.
---
 nixos/modules/system/boot/systemd-lib.nix          | 3 +++
 nixos/modules/system/boot/systemd-unit-options.nix | 9 +++++++++
 nixos/modules/system/boot/systemd.nix              | 4 ++--
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
index 2dbf15031a08..67609a83ac3a 100644
--- a/nixos/modules/system/boot/systemd-lib.nix
+++ b/nixos/modules/system/boot/systemd-lib.nix
@@ -36,6 +36,9 @@ in rec {
 
   digits = map toString (range 0 9);
 
+  # Apply a list of overrideAttrs functions to a drv
+  applyOverrides = drv: overrides: lib.foldl' (drv': override: drv'.overrideAttrs override) drv overrides;
+
   isByteFormat = s:
     let
       l = reverseList (stringToCharacters s);
diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce5..8e5492129b24 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -92,6 +92,15 @@ in rec {
       description = "The generated unit.";
     };
 
+    unitFileOverrides = mkOption {
+      description = "Overrides to apply to the derivation of the unit file";
+      type = types.listOf (types.functionTo types.attrs);
+      default = [];
+      internal = true;
+      example = [ (oA: {
+        patches = (oA.patches or []) ++ [ "$somepatch" ];
+      }) ];
+    };
   };
 
   commonUnitOptions = sharedOptions // {
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d4ae4c93468f..9ec33416d18f 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -434,7 +434,7 @@ in
         { name, config, ... }:
         { options = concreteUnitOptions;
           config = {
-            unit = mkDefault (makeUnit name config);
+            unit = mkDefault (applyOverrides (makeUnit name config) config.unitFileOverrides);
           };
         }));
     };
@@ -787,7 +787,7 @@ in
         { name, config, ... }:
         { options = concreteUnitOptions;
           config = {
-            unit = mkDefault (makeUnit name config);
+            unit = mkDefault (applyOverrides (makeUnit name config) config.unitFileOverrides);
           };
         }));
     };
