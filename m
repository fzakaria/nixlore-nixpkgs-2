From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pkgs/top-level/module: init
Date: Sun, 14 May 2023 22:11:18 +0000
Message-ID: <231940.patch.4aac481f37b8@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/4aac481f37b88db5e9184d7dde3347e74f3d3251
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix            |   6 ++
 pkgs/top-level/module/module.nix | 130 +++++++++++++++++++++++++++++++
 pkgs/top-level/module/tests.nix  |  59 ++++++++++++++
 3 files changed, 195 insertions(+)
 create mode 100644 pkgs/top-level/module/module.nix
 create mode 100644 pkgs/top-level/module/tests.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index b6793d25b6e2..ce4afc31f517 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -101,4 +101,10 @@ with pkgs;
   };
 
   pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
+
+  top-level = recurseIntoAttrs {
+    module = recurseIntoAttrs (
+      (callPackage ../top-level/module/tests.nix { }).tests
+    );
+  };
 }
diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
new file mode 100644
index 000000000000..dffce13accb7
--- /dev/null
+++ b/pkgs/top-level/module/module.nix
@@ -0,0 +1,130 @@
+/*
+  A [module] for invoking Nixpkgs.
+
+  This module is a public interface for use in third party module system
+  applications, so that they can re-expose the Nixpkgs configuration logic to
+  their users.
+
+  It declares its options without a prefix like `nixpkgs.*`, so it is meant to
+  be imported in a submodule.
+
+  This module is based on the NixOS `misc/nixpkgs.nix` module, but it gets rid
+  of legacy options. It may be used to replace that module after legacy options
+  have been deprecated and removed.
+
+  As this module declares an option named `config`, you're recommended to pass
+  `shorthandOnlyDefinesConfig = true` to `types.submoduleWith`.
+
+  module: https://nixos.org/manual/nixpkgs/unstable/#module-system
+*/
+{ lib, config, options, ... }:
+
+let
+  inherit (lib) mkOption types literalExpression;
+
+  optDefaultPrio = (lib.mkOptionDefault null).priority;
+
+  isCross = config.buildPlatform != config.hostPlatform;
+  systemArgs =
+    if isCross
+    then {
+      localSystem = config.buildPlatform;
+      crossSystem = config.hostPlatform;
+    }
+    else {
+      localSystem = config.hostPlatform;
+    };
+
+  pkgs =
+      import ../default.nix ({
+        inherit (config) config overlays;
+      } // systemArgs);
+
+  # TODO: write a better type that checks that the definition ordering is
+  #       unambiguous under import order.
+  overlayType = types.functionTo (types.functionTo types.raw);
+
+in
+{
+  options = {
+    hostPlatform = mkOption {
+      type = types.coercedTo types.str lib.systems.elaborate types.attrs;
+      description = lib.mdDoc ''
+        Specifies the platform where the package will run.
+
+        To cross-compile, also set the `buildPlatform` option.
+
+        Ignored when the `pkgs` option is overridden.
+      '';
+    };
+    buildPlatform = mkOption {
+      type = types.coercedTo types.str lib.systems.elaborate types.attrs;
+      description = lib.mdDoc ''
+        Specifies the platform where the package will be built. This is
+        optional; by default Nixpkgs will perform native compilation.
+
+        Setting this option will cause NixOS to be cross-compiled.
+
+        Ignored when the `pkgs` option is overridden.
+      '';
+      defaultText = literalExpression ''hostPlatform'';
+      default = config.hostPlatform;
+    };
+    overlays = mkOption {
+      default = [ ];
+      example = literalExpression
+        ''
+          [
+            (self: super: {
+              openssh = super.openssh.override {
+                hpnSupport = true;
+                kerberos = self.libkrb5;
+              };
+            })
+          ]
+        '';
+      type = types.listOf overlayType;
+      description = lib.mdDoc ''
+        List of overlays to use with Nixpkgs.
+        (For details, see the Nixpkgs documentation.)  It allows
+        you to override packages globally. Each function in the list
+        takes as an argument the *original* Nixpkgs.
+        The first argument should be used for finding dependencies, and
+        the second should be used for overriding recipes.
+
+        Ignored when `pkgs` option is overridden.
+      '';
+    };
+    config = mkOption {
+      default = { };
+      example = literalExpression
+        ''
+          { allowBroken = true; allowUnfree = true; }
+        '';
+      # FIXME: use a mergeable type, like NixOS but not a hack
+      type = types.unique { message = "nixpkgs/pkgs/top-level/module.nix: Merging is not supported for the Nixpkgs config option yet."; } types.attrs;
+      description = lib.mdDoc ''
+        The configuration of the Nix Packages collection.  (For
+        details, see the Nixpkgs documentation.)  It allows you to set
+        package configuration options.
+
+        Ignored when the `pkgs` option is overridden.
+      '';
+    };
+    pkgs = mkOption {
+      type = types.pkgs;
+      description = lib.mdDoc ''
+        This option's value is initialized by its siblings `hostPlatform`, `overlays`, `config`, etc.
+
+        It contains the Nixpkgs package set. [The package search on search.nixos.org](https://search.nixos.org/packages) lists virtually all packages in this set, although `overlays` can change and add packages.
+
+        You could override the value if you have specific instantiation of Nixpkgs
+        that you would like to use, but note that this will cause those sibling options
+        to be ignored.
+      '';
+    };
+  };
+  config = {
+    inherit pkgs;
+  };
+}
diff --git a/pkgs/top-level/module/tests.nix b/pkgs/top-level/module/tests.nix
new file mode 100644
index 000000000000..9cf4c00c369d
--- /dev/null
+++ b/pkgs/top-level/module/tests.nix
@@ -0,0 +1,59 @@
+/*
+  Run
+  [nixpkgs]$ nix-build -A tests.top-level.module --show-trace
+
+  Repl
+  [nixpkgs]$ nix repl pkgs/top-level/module/tests.nix --show-trace
+  nix-repl> tests
+  "ok"
+*/
+
+# This function is `callPackage`d, but we'd like to load it in nix repl as well,
+# so we add some defaults.
+{ lib ? import ../../../lib, emptyFile ? "ok" }:
+
+# We define use a rec {} mostly as a let binding, as the tests attribute is all
+# that really matters for running the tests. However, having access to all the
+# other attributes is useful for debugging.
+rec {
+  inherit (lib) evalModules;
+
+  invokeModule = callerModule: evalModules { modules = [ ./module.nix callerModule ]; };
+
+  basic = invokeModule { hostPlatform = "x86_64-linux"; };
+  basicExpect = import ../default.nix { localSystem = "x86_64-linux"; };
+
+  cross = invokeModule { buildPlatform = "x86_64-linux"; hostPlatform = "aarch64-linux"; };
+  crossExpect = import ../default.nix { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; };
+
+  overlayExample = self: super: { hello = super.hello.overrideAttrs (old: { name = "helloFromOverlay"; }); };
+
+  overlay = invokeModule {
+    hostPlatform = "x86_64-linux";
+    overlays = [ overlayExample ];
+  };
+  # overlayExpect = import ../default.nix { localSystem = "x86_64-linux"; overlays = [ overlayExample ]; };
+
+  havingConfig = invokeModule {
+    # Defining a value for an option named `config` is a bit awkward withou
+    # the shorthand syntax. This is noted in the module file's top comment.
+    config = {
+      hostPlatform = "x86_64-linux";
+      config = {
+        # Not the most popular config option, but one that is easy to test.
+        perlPackageOverrides = pkgs: { just-a-proof-of-use = true; };
+      };
+    };
+  };
+
+  tests =
+    assert basic.config.pkgs.hello == basicExpect.hello;
+
+    assert cross.config.pkgs.hello == crossExpect.hello;
+
+    assert overlay.config.pkgs.hello.name == "helloFromOverlay";
+
+    assert havingConfig.config.pkgs.perlPackages.just-a-proof-of-use;
+
+    emptyFile;
+}
