From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] nixos/testing: Add matrix.<decision>.choice.<choice>.value alias
Date: Mon, 06 Jun 2022 14:17:23 +0000
Message-ID: <176557.patch.66ac8ed3fc20@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/66ac8ed3fc20abbfe23cbb90c26141eaefa65f37
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../writing-nixos-tests.section.md            |  2 +-
 nixos/lib/testing/matrix.nix                  | 27 ++++++++++++++++---
 nixos/tests/hostname.nix                      |  4 +--
 3 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 82304ab78382..6a0deff1e9e8 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -523,7 +523,7 @@ It has picked up on the `matrix` and only returns the derivations constructed fo
 
 The arguments to the test module, which is called by `runTest` to create each configuration in the matrix, are built up as follows:
  - `<decision>` in `matrix.<decision>` corresponds to the argument name to the test module.
- - `<choice>` in `choice.<choice>` corresponds to the named argument's value as a string. Non-string values can be set with `_module.args` or other options inside [`choice.<choice>.module`](#opt-matrix._name_.choice._name_.module).
+ - `<choice>` in `choice.<choice>` corresponds to the named argument's value as a string by default. A different value can be set with [`choice.<choice>.value`](#opt-matrix._name_.choice._name_.value) or by adding configuration via [`choice.<choice>.module`](#opt-matrix._name_.choice._name_.module).
 
 `runTest` works by invoking the module system to lazily produce all option values, and then extracts only specific values from it.
 This means that some options exist, but are never evaluated.
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 3870adf27bb9..8c20fcc1ec65 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -86,7 +86,7 @@ let
     };
   };
 
-  choiceModule = decisionName: extendModules: { name, ... }: {
+  choiceModule = decisionName: extendModules: { config, name, ... }: {
     options = {
       enable = mkOption {
         description = mdDoc ''
@@ -125,17 +125,36 @@ let
           NixOS-level options can be specified in the {option}`nodes.<name>` and {option}`defaults` sub-options.
         '';
         example = { defaults.services.foo.backend = "xyz"; };
-        type = (extendModules { modules = [ (inMatrixModule decisionName name) ]; }).type;
+        type = (extendModules { modules = [ (inMatrixModule decisionName name config.value) ]; }).type;
         default = { };
         visible = "shallow";
       };
+      value = mkOption {
+        type = types.raw;
+        description = mdDoc ''
+          A value for the module argument that has the name of the decision name.
+
+          Example:
+
+          ```nix
+          { package, ... }:
+          {
+            matrix.package.choice.hello.value = pkgs.hello;
+
+            nodes.machine = f (package.version);
+          }
+          ```
+        '';
+        defaultText = lib.literalMD "The name of the choice as a string.";
+        default = name;
+      };
     };
   };
 
-  inMatrixModule = decisionName: choiceName:
+  inMatrixModule = decisionName: choiceName: choiceValue:
     {
       config = {
-        _module.args.${decisionName} = lib.mkDefault choiceName;
+        _module.args.${decisionName} = lib.mkDefault choiceValue;
         matrixDecisionsMade.${decisionName} = choiceName;
         matrixIsRoot = false;
       };
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 01376e946595..cb53e433d48b 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -17,8 +17,8 @@ in
 
   name = "hostname-${fqdn}";
 
-  matrix.domain.choice.explicit.module._module.args.domain = "adomain";
-  matrix.domain.choice.implicit.module._module.args.domain = null;
+  matrix.domain.choice.explicit.value = "adomain";
+  matrix.domain.choice.implicit.value = null;
 
   nodes.machine = { lib, pkgs, ... }: {
     networking.hostName = hostName;
