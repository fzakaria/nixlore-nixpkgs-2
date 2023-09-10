From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.lsp_2_1_0_0: fix build
Date: Sun, 10 Sep 2023 23:33:31 +0000
Message-ID: <254464.patch.bee45170a50f@nixpkgs.nixlore.dev>
In-Reply-To: <254464@nixpkgs.nixlore.dev>
References: <254464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254464/commits/bee45170a50f2ae6470dad8ec9bbb77aa6e34743
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran
```
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```

Now this is successful:
```
nix build .#haskellPackages.lsp_2_1_0_0
```

Closes: https://github.com/NixOS/nixpkgs/issues/250091
---
 .../configuration-hackage2nix/transitive-broken.yaml         | 4 ----
 pkgs/development/haskell-modules/configuration-nix.nix       | 5 +++++
 pkgs/development/haskell-modules/hackage-packages.nix        | 4 ----
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 10340d5afe6c..9267284cee22 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -4015,11 +4015,7 @@ dont-distribute-packages:
  - temporal-csound
  - ten-lens
  - ten-unordered-containers
- - tensorflow
- - tensorflow-core-ops
- - tensorflow-logging
  - tensorflow-opgen
- - tensorflow-ops
  - tensorflow-proto
  - terminal-text
  - terrahs
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6b8e254c3af9..bb4231f32601 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -704,6 +704,11 @@ self: super: builtins.intersectAttrs super {
     librarySystemDepends = drv.librarySystemDepends or [] ++ [ pkgs.cyrus_sasl.dev ];
   }) super.LDAP);
 
+  # lsp 2.1.0.0 requires lsp-types >= 2.0.1 & < 2.1
+  lsp_2_1_0_0 = super.lsp_2_1_0_0.overrideScope (hfinal: hprev: {
+    lsp-types = hfinal.lsp-types_2_0_1_0;
+  });
+
   # Not running the "example" test because it requires a binary from lsps test
   # suite which is not part of the output of lsp.
   lsp-test = overrideCabal (old: { testTarget = "tests func-test"; }) super.lsp-test;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3d7bcf49a143..7149e3a909bc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -288325,7 +288325,6 @@ self: {
        ];
        description = "TensorFlow bindings";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) libtensorflow;};
 
   "tensorflow-core-ops" = callPackage
@@ -288346,7 +288345,6 @@ self: {
        ];
        description = "Haskell wrappers for Core Tensorflow Ops";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tensorflow-logging" = callPackage
@@ -288375,7 +288373,6 @@ self: {
        ];
        description = "TensorBoard related functionality";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tensorflow-mnist" = callPackage
@@ -288459,7 +288456,6 @@ self: {
        ];
        description = "Friendly layer around TensorFlow bindings";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tensorflow-proto" = callPackage
