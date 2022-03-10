From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions: add cachix, hci to passthru.tests
Date: Thu, 10 Mar 2022 14:43:26 +0000
Message-ID: <163572.patch.4098f7dd8b53@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572/commits/4098f7dd8b53d222decefb5714e8b46e39388356
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make ofborg build these reverse dependencies when Nix
is updated or changed.

A simpler solution wasn't possible because of the requirements
 - use a separate pin (as the bindings often need a new release)
 - add the passthru.tests to the correct version
 - specify the version only once (prone to bitrot otherwise)

... and the technical requirement that a dynamic attribute can not
redefine an attribute.
An overlay gives us a `super` attrset, which is perfect for the task.
The separation of concerns is also neat.
---
 .../haskell-modules/configuration-nix.nix     |  8 ++---
 .../haskell-modules/nix-versions-overlay.nix  | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/nix-versions-overlay.nix

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c8893a751fd1..4aba79b5d9e0 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -864,11 +864,11 @@ self: super: builtins.intersectAttrs super {
 
   rel8 = addTestToolDepend pkgs.postgresql super.rel8;
 
-  cachix = generateOptparseApplicativeCompletion "cachix" (super.cachix.override { nix = pkgs.nixVersions.nix_2_4; });
+  cachix = generateOptparseApplicativeCompletion "cachix" (super.cachix.override { nix = pkgs.nixVersions.hercules-ci; });
 
-  hercules-ci-agent = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-agent.override { nix = pkgs.nixVersions.nix_2_4; });
-  hercules-ci-cnix-expr = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-cnix-expr.override { nix = pkgs.nixVersions.nix_2_4; });
-  hercules-ci-cnix-store = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-cnix-store.override { nix = pkgs.nixVersions.nix_2_4; });
+  hercules-ci-agent = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-agent.override { nix = pkgs.nixVersions.hercules-ci; });
+  hercules-ci-cnix-expr = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-cnix-expr.override { nix = pkgs.nixVersions.hercules-ci; });
+  hercules-ci-cnix-store = appendConfigureFlag "-fnix-2_4" (super.hercules-ci-cnix-store.override { nix = pkgs.nixVersions.hercules-ci; });
 
   # Enable extra optimisations which increase build time, but also
   # later compiler performance, so we should do this for user's benefit.
diff --git a/pkgs/development/haskell-modules/nix-versions-overlay.nix b/pkgs/development/haskell-modules/nix-versions-overlay.nix
new file mode 100644
index 000000000000..f471536453a4
--- /dev/null
+++ b/pkgs/development/haskell-modules/nix-versions-overlay.nix
@@ -0,0 +1,29 @@
+# Wire up the alias and passthru.tests for the hercules-ci-cnix-* bindings
+{
+  # Latest nix version supported by haskellPackages.hercules-cnix-* bindings,
+  # used in hercules-ci-agent and cachix.
+  # Aliasing this separately unblocks updates that require a release of the
+  # bindings.
+  hercules-ci-cnix-nix-version ? "nix_2_4"
+
+  # passthru.tests
+, cachix
+, hercules-ci-agent
+, hci
+, lib
+}:
+
+self: super:
+lib.throwIfNot (lib.hasAttr hercules-ci-cnix-nix-version super)
+  "Please restore nixVersions.${hercules-ci-cnix-nix-version} or update the version in ${toString ./nix-versions-overlay.nix}"
+{
+  hercules-ci = self.${hercules-ci-cnix-nix-version};
+  # Add passthru.tests to the original def, so ofborg can always find them.
+  ${hercules-ci-cnix-nix-version} = super.${hercules-ci-cnix-nix-version}.overrideAttrs (o: {
+    passthru = o.passthru or { } // {
+      tests = o.passthru.tests or { } // {
+        inherit cachix hercules-ci-agent hci;
+      };
+    };
+  });
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4580a6e9040d..04e6cd9ad8c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33389,11 +33389,11 @@ with pkgs;
 
   neo = callPackage ../applications/misc/neo { };
 
-  nixVersions = recurseIntoAttrs (callPackage ../tools/package-management/nix {
+  nixVersions = recurseIntoAttrs ((callPackage ../tools/package-management/nix {
     storeDir = config.nix.storeDir or "/nix/store";
     stateDir = config.nix.stateDir or "/nix/var";
     inherit (darwin.apple_sdk.frameworks) Security;
-  });
+  }).extend (callPackage ../development/haskell-modules/nix-versions-overlay.nix {}));
 
   nix = nixVersions.stable;
 
