From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] nixos/testing: Add matrix.<decision>.isBool convenience
Date: Mon, 06 Jun 2022 14:17:24 +0000
Message-ID: <176557.patch.0a157f3eeb6c@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/0a157f3eeb6c7c4dc45c6b1de2665c5c55162b57
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 8c20fcc1ec65..ab00e4d8500f 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -7,6 +7,7 @@ let
   extend = module: config.callTest ((extendModule module).config.result);
 
   decisionModule = decision@{ name, ... }: {
+    imports = [ boolModule ];
     options = {
       choice = mkOption {
         type = types.lazyAttrsOf (types.submodule (choiceModule decision.name extendModules));
@@ -160,6 +161,29 @@ let
       };
     };
 
+  boolModule = { config, ... }: {
+    options = {
+      isBool = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Convenience option to define the choices as `true` and `false`.
+
+          Equivalent to
+
+          ```nix
+          choice.true.value = true;
+          choice.false.value = false;
+          ```
+        '';
+      };
+    };
+    config = lib.mkIf config.isBool {
+      choice.true.value = true;
+      choice.false.value = false;
+    };
+  };
+
 in
 {
   options = {
