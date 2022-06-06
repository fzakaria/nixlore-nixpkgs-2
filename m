From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] nixos/testing: Add matrix.<name>.choice.<name>.enable
Date: Mon, 06 Jun 2022 14:17:22 +0000
Message-ID: <176557.patch.dd150e74b22e@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/dd150e74b22ef3dea6e26aa0d9f92af20b38ab89
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../writing-nixos-tests.section.md            |  4 +-
 nixos/lib/testing/matrix.nix                  | 47 +++++++++++++++++--
 2 files changed, 45 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 83179ecec936..82304ab78382 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -643,14 +643,12 @@ The reason is that `matrix.foo.choice.qux.module.something` refers to a module a
 
 In this example, hardcoding the value of `foo`, `"qux"`, was also a valid solution.
 
-<!-- TBD
 ### Omitting combinations from the test matrix {#sec-nixos-test-matrix-ordering}
 
 The previous section described that it is possible to reference information from parent nodes of the "decision tree" constructed by `matrix.*` options.
 By referencing such partially decided scopes, we can construct a test matrix where some combinations are skipped.
 
-This is achieved with the [`matrix.<name>.enable`](#opt-matrix._name_.enable) and [`matrix.<decision>.after`](#opt-matrix._name_.after) options.
--->
+This is achieved with the [`matrix.<name>.choice.<name>.enable`](#test-opt-matrix._name_.enable) option.
 
 ## Test Options Reference {#sec-test-options-reference}
 
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 361d2ba9fddc..3870adf27bb9 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -52,6 +52,10 @@ let
           choices will be applied, and the depth of the relevant subtree
           returned by `runTest` will be reduced by one node.
 
+          A similar effect can be achieved with
+          {option}`matrix.<name>.choice.<name>.enable`, which allows single
+          choices to be omitted, but does not reduce the decision tree depth.
+
           By avoiding useless test parameter combinations, you can reduce your testing workload,
           and by avoiding nonsensical combinations, you can make all reasonable tests pass.
 
@@ -84,6 +88,36 @@ let
 
   choiceModule = decisionName: extendModules: { name, ... }: {
     options = {
+      enable = mkOption {
+        description = mdDoc ''
+          Whether to produce a test for this choice.
+
+          This can be used in combination with {option}`matrix.<name>.after` to
+          make sure all information is present. For example:
+
+          ```nix
+          { backend, ... }: {
+            matrix.backend.choice.rest = ...;
+            matrix.backend.choice.smtp = ...;
+
+            # Make sure testsuite logic only runs where backend
+            # has been decided.
+            matrix.testsuite.after = ["backend"];
+
+            matrix.testsuite.choice.transactions = {
+
+              # The SMTP backend does not support transactions.
+              enable = backend != "smtp";
+
+              module = ...;
+            };
+            matrix.testsuite.choice.login = ...;
+          }
+          ```
+        '';
+        type = types.bool;
+        default = true;
+      };
       module = mkOption {
         description = mdDoc ''
           The effects of making a choice. You can specify any test-level option here.
@@ -248,8 +282,15 @@ in
       if sortedEnable == [ ]
       then config
       else
-        lib.recurseIntoAttrs (
-          lib.mapAttrs' (k: v: lib.nameValuePair "${nextDecision}-${k}" v.module.result) config.matrix.${nextDecision}.choice
-        ) // config.exposeIntermediateAttrs config;
+        lib.recurseIntoAttrs
+          (
+            lib.mapAttrs'
+              (k: v: lib.nameValuePair "${nextDecision}-${k}" v.module.result)
+              (lib.filterAttrs
+                (k: v: v.enable)
+                config.matrix.${nextDecision}.choice
+              )
+          )
+        // config.exposeIntermediateAttrs config;
   };
 }
