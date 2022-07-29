From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 09:55:41 +0000
Message-ID: <176557.c1199090569@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1199090569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff of fixups, which are about to disappear into a rebase in an attempt to have somewhat of an acceptable commit history. Thanks @fricklerhandwerk! :heart:
```diff
diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index cf16ba88273..1e9ae075702 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -643,7 +643,9 @@ Here are examples of package tests:
 
 Like [package tests](#ssec-package-tests-writing) as shown above, [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests) can also be linked to a package, so that the tests can be easily run when changing the related package.
 
-The basic way to set the `tests` attribute, if we're willing to make some assumptions, is the following. We use the `nginx` package as an example:
+The basic way to set the `tests` attribute is the following.
+
+We use the `nginx` package as an example:
 
 ```nix
 { stdenv, lib, nixosTests }:
@@ -663,12 +665,13 @@ stdenv.mkDerivation {

 However, we're not guaranteed that `nixosTests.nginx` uses our package definition.
 Furthermore, some `nixosTests` have a test matrix that tests multiple versions.
+
 Let's look at `cassandra` for a more complete example:

 ```nix
 { stdenv, lib, nixosTests }:
 
-# 1. finalAttrs.finalPackage is the correct package, even after `overrideAttrs`.
+# 1. `finalAttrs.finalPackage` is the correct package, even after `overrideAttrs`.
 stdenv.mkDerivation (finalAttrs: {
   ...
 
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index ead9f27bb83..d3cfaba78af 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -213,7 +213,9 @@ runCommand "my-package-test" {
 
 A timeout (in seconds) for building the derivation. If the derivation takes longer than this time to build, it can fail due to breaking the timeout. However, all computers do not have the same computing power, hence some builders may decide to apply a multiplicative factor to this value. When filling this value in, try to keep it approximately consistent with other values already present in `nixpkgs`.
 
-This setting may be lost when the package is used as a dependency instead of being presented directly an evaluation process that handles the `meta.timeout` attribute. Meta attributes are not stored in the derivation.
+`meta` attributes are not stored in the instantiated derivation.
+Therefore, this setting may be lost when the package is used as a dependency.
+To be effective, it must be presented directly to an evaluation process that handles the `meta.timeout` attribute.
 
 ### `hydraPlatforms` {#var-meta-hydraPlatforms}
 
diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index df3eb1d466e..6170057442d 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -38,8 +38,6 @@ directory.
 
 ## Interactive-only test configuration {#sec-nixos-test-interactive-configuration}
 
-You can add configuration that is specific to the interactive test driver,
-by adding to the `interactive` option, which is copy of the regular test options
-namespace, which is used by the interactive test driver.
-This is useful for troubleshooting adaptations that you don't want to apply to
-regular test runs.
+You can add configuration that is specific to the interactive test driver, by adding to the `interactive` option.
+`interactive` is a copy of the regular test options namespace, and is used by the interactive test driver.
+It can be helpful for troubleshooting changes that you don't want to apply to regular test runs.
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index e7406173ba5..94568bf3a12 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -1,6 +1,6 @@
 # Writing Tests {#sec-writing-nixos-tests}
 
-A NixOS test is a Nix module that has the following structure:
+A NixOS test is a module that has the following structure:
 
 ```nix
 {
@@ -22,9 +22,9 @@ A NixOS test is a Nix module that has the following structure:
 ```
 
 We refer to the whole test above as a test module, whereas the values
-in [`nodes.<name>`](#opt-nodes) are NixOS modules. (A NixOS configuration is a module.)
+in [`nodes.<name>`](#opt-nodes) are NixOS modules themselves.
 
-The option [`testScript`](#opt-testScript) is a bit of Python code that executes the
+The option [`testScript`](#opt-testScript) is a piece of Python code that executes the
 test (described below). During the test, it will start one or more
 virtual machines, the configuration of which is described by
 the option [`nodes`](#opt-nodes).
@@ -39,35 +39,36 @@ It uses two client nodes to test correct locking across server crashes.
 
 ## Calling a test {#sec-calling-nixos-tests}
 
-Tests are invoked a bit differently depending on whether the test lives in NixOS or in another project.
+Tests are invoked differently depending on whether the test is part of NixOS or lives in a different project.
 
 ### Testing within NixOS {#sec-call-nixos-test-in-nixos}
 
-Test modules can be instantiated into derivations in multiple ways.
-
 Tests that are part of NixOS are added to [`nixos/tests/all-tests.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix).
 
 ```nix
   hostname = runTest ./hostname.nix;
 ```
 
-Overrides can be added by defining an anonymous module in `all-tests.nix`.
-For the purpose of constructing a test matrix, [use the `matrix` options](#sec-nixos-test-matrix) instead.
+Overrides can be added by defining an anonymous module in `all-tests.nix` and passing it to `runTest`.
+For the purpose of constructing a test matrix, use the [`matrix` options](#sec-nixos-test-matrix) instead.
 
 ```nix
-  hostname = runTest { imports = [ ./hostname.nix ]; defaults.networking.firewall.enable = false; };
+  hostname = runTest {
+    imports = [ ./hostname.nix ];
+    defaults.networking.firewall.enable = false;
+  };
 ```
 
-You can run a test with attribute name `mytest` in `nixos/tests/all-tests.nix` by invoking:
+You can run a test with attribute name `hostname` in `nixos/tests/all-tests.nix` by invoking:
 
 ```shell
 cd /my/git/clone/of/nixpkgs
-nix-build -A nixosTests.mytest
+nix-build -A nixosTests.hostname
 ```
 
 ### Testing outside the NixOS project {#sec-call-nixos-test-outside-nixos}
 
-Outside the `nixpkgs` repository, you can instantiate the test by first acquiring the NixOS library,
+Outside the `nixpkgs` repository, you can instantiate the test by first importing the NixOS library,
 
 ```nix
 # regular nix
@@ -91,7 +92,7 @@ nixos-lib.runTest {
 }
 ```
 
-`runTest` returns a derivation that runs the test, or an attrset tree of such derivations.
+`runTest` returns a derivation that runs the test, or a tree of attribute sets containing such derivations.
 
 ## Configuring the nodes {#sec-nixos-test-nodes}
 
@@ -493,7 +494,8 @@ the `matrix.<decision>.choice.<choice>.module` options.
 Laziness makes this pattern efficient.
 
 The test framework ([`runTest`](#sec-calling-nixos-tests)) takes care of
-traversing the choices.
+traversing the choices one by one, constructing a tree of attribute sets where
+each edge represents a choice.
 
 A parameterized test may look as follows:
 
@@ -516,14 +518,14 @@ A parameterized test may look as follows:
 }
 ```
-Instead of a single derivation, the test framework now returns:
+`runTest` transforms this to:

 ```nix
 {
   backend-rest = «derivation /nix/store/…-foo-rest.drv»;
   backend-smtp = «derivation /nix/store/…-foo-smtp.drv»;
 
-  # make nix-build traverse this attrset
+  # make `nix-build` traverse this attrset to evaluate nested tests
   recurseForDerivations = true;
   # …
 }
@@ -531,21 +533,27 @@ Instead of a single derivation, the test framework now returns:
 
 It has picked up on the `matrix` and only returns the derivations constructed for each choice.
 
-The test related options such as `nodes` at the root of the test configuration still exist there, but are not demanded by `runTest`, so only their copies at each of the choices are evaluated. Hence, the "root" can see the consequences of the choices.
+`runTest` works by invoking the module system to lazily produce all option values, and then extracts the relevant values from it.
+This means that some options exist, but are never evaluated. For example, when `matrix` isn't empty, `nodes.<name>` is ignored in favor of `matrix.<decision>.choice.<choice>.module.nodes.<name>`.
+
+Nonetheless, the definitions that would contribute to `nodes.<name>` are useful, as they contribute to `matrix.<decision>.choice.<choice>.module.nodes.<name>`. The `module` option always duplicates and extends the root of the test configuration.
 
 Some variations aren't simply parametric, but require specific configuration for some choices.
-These can be added in the `module` submodule:
+These can be added in the `module` submodule.
+
+The following example shows how tests in a test matrix can be quite different, while sharing common configuration.
 
 ```nix
 { lib, setup, ... }: {
-  matrix.backend.choice.smtp.module = { lib, setup, ... }: {
+  matrix.backend.choice.smtp.module = { lib, ... }: {
     defaults.services.foo.backend = "smtp";
     nodes.smtpserver = { … };
     _module.args.setup = "";
   };
-  matrix.backend.choice.rest.module = { lib, setup, ... }: {
+  matrix.backend.choice.rest.module = { lib, ... }: {
     _module.args.setup = ''
       # extra setup for the rest backend
+      # …
     '';
   };

@@ -557,12 +565,34 @@ These can be added in the `module` submodule:
 }
 ```
 
-And finally, some tests truly form a matrix, as they have two (or more) parameters, such as this example, producing the 6 test derivations that form the Cartesian product of `backend` and `testsuite`.
+The example shows the solutions to the following problems:
+ - The test cases require different configuration. For example, the `smtp` test sets the backend to `"smtp"` for all nodes, instead of relying on the default value.
+ - One test case requires an extra VM. `nodes.smtpserver` is only defined for the `smtp` test.
+ - One test case needs extra setup to be done in the `testScript`. It uses an ad hoc module argument called `setup` to achieve this.
+
+You may notice that the test appears to pull a `setup` value out of thin air, and indeed this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.module` options. Thanks to laziness, this is not a problem.
+
+You may also notice that there was no use of the `backend` module argument anymore, as all decisions' effects were defined in the `matrix.<...>.module` options. You could re-add the `backend` to the parameter list to combine both styles.
+
+If you have many test cases, but few non-empty `setup` values, you could define a default value for the module argument instead:
+
+```nix
+{ lib, setup, ... }: {
+  _module.args.setup = lib.mkDefault "";
+  matrix.backend.choice.smtp.module = { lib, ... }: {
+    defaults.services.foo.backend = "smtp";
+    nodes.smtpserver = { … };
+  };
+  # …
+}
+```
+
+If you are writing a reusable module, you may declare a regular option instead, using `lib.mkOption`. <!-- TODO refer to a "reusable modules" section in module system docs (to be written) -->
 
-Note that the modules inside `module` submodule can access their parent's module
-arguments through the lexical scope, where the matrix choice has not been decided
-yet. Any such parameters must be ignored or repeated inside the `module` submodule
-to get the final value.
+### Multiple decisions {#sec-nixos-test-matrix-multiple-decisions}
+
+And finally, some tests truly form a matrix, as they have two (or more) parameters.
+The following example produces the 6 test derivations that form the Cartesian product of `backend` and `testsuite`.
 
 ```nix
 { backend, testsuite, ... }: {
@@ -587,6 +617,40 @@ to get the final value.
 }
 ```
 
+### Ordering and caveats {#sec-nixos-test-matrix-ordering}
+
+It is usually sufficient to think only about the final test configuration where all decisions have been made, but it is possible to access non-final test configurations, on purpose or by accident.
+
+This possibility is useful when the availability of some choices depends on previous choices, to construct something akin to a decision tree rather than a matrix. See [`matrix.<name>.enable`](#opt-matrix._name_.enable).
+
+However, it can also be unexpected, when you use a "free variable" in `matrix.<...>.module`; a variable from the lexical scope, rather module arguments declared by the expression following `module =`. For example:
+
+```nix
+{ y, ... }: {
+  matrix.x.choice.foo.module =
+    # the following expression has `y` as a free variable:
+    {
+      # this `y` does not come from the final configuration, but rather from
+      # an incomplete configuration where `x` has not been decided yet.
+      bar = y;
+    };
+  matrix.y = …;
+}
+```
+
+The dependency on `y` can be fixed by declaring it as a module argument, so that it comes from the final test configuration.
+
+```nix
+{ ... }: {
+  matrix.x.choice.foo.module = { y, ... }: {
+    bar = y;
+  };
+  matrix.y = …;
+}
+```
+
+You could also fix it by [ordering](See [`matrix.<decision>.after`](#opt-matrix._name_.after).) `x` to be decided after `y`. This is only preferable for dependencies that aren't in `matrix.<...>.module`.
+
 ## Test Options Reference {#sec-test-options-reference}
 
 The following options can be used when writing tests.
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 97a2eb4ed76..fe1145a901a 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -58,7 +58,9 @@ let
         description = ''
           A attribute set where each attribute name corresponds to a choice; a single outcome of the decision.
 
-          When you define `matrix.foo.choice.bar`, the (new) module argument `foo` will be set to `bar` in a reinstantiation of the test configuration that produces the final test.
+          When you define `matrix.foo.choice.bar`, it creates a copy of the test configuration inside `matrix.foo.choice.bar.module`, where the module argument `foo` will be set to `bar`.
+
+          `runTest` will traverse all matrix choices, so that in all the final test configurations it returns, a choice for `foo` has been made.
         '';
       };
     };
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index d28eba425b3..0cd07d8afd2 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -8,7 +8,7 @@ in
       type = types.lazyAttrsOf types.raw;
       description = mdDoc ''
         Attributes to add to the returned derivations,
-        but are not necessarily part of the build.
+        which are not necessarily part of the build.
 
         This is a bit like doing `drv // { myAttr = true; }` (which would be lost by `overrideAttrs`).
         It does not change the actual derivation, but adds the attribute nonetheless, so that
         
```
