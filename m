From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] modules.generic.nixpkgs: Add optimization machinery
Date: Sun, 14 May 2023 22:11:20 +0000
Message-ID: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/740953402c9a89297885bc74be70702d2ea68b68
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/module/module.nix | 52 ++++++++++++++++++++++++---
 pkgs/top-level/module/tests.nix  | 61 ++++++++++++++++++++++++++++++++
 2 files changed, 109 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
index dffce13accb7..c8382492b4cd 100644
--- a/pkgs/top-level/module/module.nix
+++ b/pkgs/top-level/module/module.nix
@@ -36,14 +36,34 @@ let
     };
 
   pkgs =
-      import ../default.nix ({
-        inherit (config) config overlays;
-      } // systemArgs);
+      import ../default.nix (
+        # NOTE: make inputsSet covers all parameters; see _memoize
+        #       Convenience options that write to inputsSet should be omitted.
+        #       This point is that inputsSet must form a unique key so that
+        #       memoization optimizations are safe.
+        {
+          inherit (config) config overlays;
+        } // systemArgs
+      );
 
   # TODO: write a better type that checks that the definition ordering is
   #       unambiguous under import order.
   overlayType = types.functionTo (types.functionTo types.raw);
 
+  # A unique key for the Nixpkgs package set to be instantiated.
+  #
+  # This is only relevant for _memoize - ie when you're writing or troubleshooting
+  # a module system application that uses _memoize to memoize things.
+  #
+  # Default values and unset values are omitted so that future additions to the
+  # key are usable with _memoize implementations that are not aware of them,
+  # as long as these additions are unused.
+  inputsSet = lib.filterAttrs
+    (_: v: v != v.isDefined && v.highestPrio < optDefaultPrio)
+    {
+      inherit (options) hostPlatform buildPlatform overlays config;
+    };
+
 in
 {
   options = {
@@ -123,8 +143,32 @@ in
         to be ignored.
       '';
     };
+    _memoize = mkOption {
+      type = types.functionTo types.pkgs;
+      description = lib.mdDoc ''
+        Memoization is a caching technique employed in functional languages, by putting thunks or results in a shared data structure.
+
+        Reusing the same Nixpkgs instance in multiple places can save a bit of time and a lot of memory.
+
+        `_memoize` is a hook that allows you to "alter" the Nixpkgs package that is generated for the `pkgs` value.
+        This *should* only be done in accordance with other options such as `hostPlatform`, `overlays`, and `config`, but it is not enforced. It is *your* responsibility. To help you out a bit, this hook is passed `inputsSet`, which contains the options that this module knows your function must take into account. If your implementation does not recognize one of these options, it must return the `pkgs` argument.
+
+        The Nixpkgs flake uses this to return the actual `legacyPackages.''${hostPlatform}` set *if* an equivalent Nixpkgs set would be constructed - ie the other options are all defaults.
+      '';
+      internal = true;
+      default = { pkgs, ... }: pkgs;
+      example = literalExpression ''
+        { pkgs, inputsSet, ... }:
+          if lib.mapAttrs (_: _: null) (builtins.removeAttrs inputsSet ["hostPlatform"])
+             != { hostPlatform = null; }
+          then pkgs
+          else
+            # Get a shared instance
+            legacyPackages.''${hostPlatform}
+      '';
+    };
   };
   config = {
-    inherit pkgs;
+    pkgs = config._memoize { inherit pkgs inputsSet; };
   };
 }
diff --git a/pkgs/top-level/module/tests.nix b/pkgs/top-level/module/tests.nix
index 9cf4c00c369d..653eb800ddac 100644
--- a/pkgs/top-level/module/tests.nix
+++ b/pkgs/top-level/module/tests.nix
@@ -18,6 +18,15 @@
 rec {
   inherit (lib) evalModules;
 
+  # Helper functions
+  noValues = lib.mapAttrs (_: _: null);
+  shouldBe = actual: expected: if actual == expected then true else
+    builtins.trace "actual:"
+    builtins.trace actual
+    builtins.trace "expected:"
+    builtins.trace expected
+    false;
+
   invokeModule = callerModule: evalModules { modules = [ ./module.nix callerModule ]; };
 
   basic = invokeModule { hostPlatform = "x86_64-linux"; };
@@ -46,6 +55,36 @@ rec {
     };
   };
 
+  optimizedSimple = invokeModule {
+    hostPlatform = "x86_64-linux";
+    _memoize = args@{ pkgs, inputsSet, ... }:
+      # Don't do this in production. _memoize should be transparent.
+      pkgs // { testData = args; };
+  };
+
+  optimizedAllOpts = invokeModule {
+    config = {
+      buildPlatform = "x86_64-linux";
+      hostPlatform = "aarch64-linux";
+      config = { allowAliases = false; allowUnfree = true; };
+      overlays = [ overlayExample ];
+      _memoize = args@{ pkgs, inputsSet, ... }:
+        # Don't do this in production. _memoize should be transparent.
+        pkgs // { testData = args; };
+    };
+  };
+
+  # All inputs that affect the construction of the package set / arguments to _memoize.
+  # Not `_memoize` because it is not an argument to itself.
+  # Not `pkgs` because it is not an argument and the result of the `_memoize` call.
+  # Not any options that are implemented by only setting one or more of the already listed options (and would be possible to move to a separate module). See the test case with removeAttrs below.
+  allInputsSet = {
+    buildPlatform = null;
+    hostPlatform = null;
+    config = null;
+    overlays = null;
+  };
+
   tests =
     assert basic.config.pkgs.hello == basicExpect.hello;
 
@@ -55,5 +94,27 @@ rec {
 
     assert havingConfig.config.pkgs.perlPackages.just-a-proof-of-use;
 
+    assert noValues optimizedSimple.config.pkgs.testData.inputsSet == { hostPlatform = null; };
+
+    assert noValues optimizedAllOpts.config.pkgs.testData.inputsSet == allInputsSet;
+
+    # Make sure that all necessary options are part of inputsSet. This will fail
+    # if an option is added without considering this. If the new option is a new
+    # addition to the unique key, it should be added to allInputsSet.
+    assert shouldBe
+      (builtins.removeAttrs (noValues optimizedAllOpts.options) [
+        # All options that do not directly affect the construction of pkgs.
+        # If a new option's effect is implemented by setting one of the options
+        # already in `inputsSet`, it does not need to be listed here.
+        #
+        # See comment on `allInputsSet`.
+        # Defined by us
+        "pkgs" "_memoize"
+
+        # From the module system itself
+        "_module"
+      ])
+      allInputsSet;
+
     emptyFile;
 }
