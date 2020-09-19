From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/activation: fix type for activationScripts and userActivationScripts
Date: Sat, 19 Sep 2020 04:05:38 +0000
Message-ID: <98257.patch.e8157cd2eca4@nixpkgs.nixlore.dev>
In-Reply-To: <98257@nixpkgs.nixlore.dev>
References: <98257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98257/commits/e8157cd2eca4f432bd556ae213d64fba22a4285b
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem: activationScripts (in my use case, deps) cannot be
overriden because merging of types.unspecified depends on the module
evaluation order.

> types.unspecified.merge [] [ { value = { text = "a"; dep = "b"; }; } { value = { dep = "c"; }; } ]
{ dep = "c"; text = "a"; }

The fix: give it a good type that handles merging in the typical way!
---
 .../system/activation/activation-script.nix     | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index ddfd1af4a319..346748e6984b 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -5,6 +5,19 @@ with lib;
 
 let
 
+  stringWithDepsType = (
+    types.coercedTo types.str noDepEntry (
+      types.submodule {
+        options.text = mkOption {
+          type = types.str;
+          default = "";
+        };
+        options.deps = mkOption {
+          type = types.listOf types.str;
+          default = [];
+        };
+      }));
+
   addAttributeName = mapAttrs (a: v: v // {
     text = ''
       #### Activation script snippet ${a}:
@@ -62,7 +75,7 @@ in
         idempotent and fast.
       '';
 
-      type = types.attrsOf types.unspecified; # FIXME
+      type = types.attrsOf stringWithDepsType;
 
       apply = set: {
         script =
@@ -125,7 +138,7 @@ in
         idempotent and fast.
       '';
 
-      type = types.attrsOf types.unspecified;
+      type = types.attrsOf stringWithDepsType;
 
       apply = set: {
         script = ''
