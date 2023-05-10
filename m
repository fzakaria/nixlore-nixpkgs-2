From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] haskellPackages.srtree: remove broken flag
Date: Wed, 10 May 2023 20:47:39 +0000
Message-ID: <231162.patch.a5387f5bec72@nixpkgs.nixlore.dev>
In-Reply-To: <231162@nixpkgs.nixlore.dev>
References: <231162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231162/commits/a5387f5bec722514a2d9750d4850e3d4dfe5a47f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml    | 1 -
 .../configuration-hackage2nix/transitive-broken.yaml         | 5 ++---
 pkgs/development/haskell-modules/hackage-packages.nix        | 4 +---
 3 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index fe9a23d01c86..66eaf7c4e884 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5021,7 +5021,6 @@ broken-packages:
   - sqlvalue-list
   - srcinst
   - srt-dhall
-  - srtree # dependency missing in job https://hydra.nixos.org/build/219208055 at 2023-05-10
   - sscan
   - ssh
   - ssh-tunnel
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 5b6f8b2737c7..cceddaf74fb3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1283,7 +1283,6 @@ dont-distribute-packages:
  - doc-review
  - domain
  - domain-aeson
- - domain-aeson_0_1_1_1
  - domain-cereal
  - domaindriven
  - dormouse-client
@@ -1448,6 +1447,7 @@ dont-distribute-packages:
  - feature-flipper-postgres
  - fedora-composes
  - fedora-img-dl
+ - fedora-repoquery
  - feed-gipeda
  - feed-translator
  - feed2lj
@@ -1514,7 +1514,7 @@ dont-distribute-packages:
  - fpnla-examples
  - frame-markdown
  - freckle-app
- - freckle-app_1_9_0_0
+ - freckle-app_1_9_0_1
  - free-functors
  - free-game
  - free-theorems-counterexamples
@@ -3007,7 +3007,6 @@ dont-distribute-packages:
  - pandoc-crossref_0_3_15_2
  - pandoc-highlighting-extensions
  - pandoc-japanese-filters
- - pandoc-symreg
  - pandora-io
  - papa
  - papa-base
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 34f4839c832e..e12843567247 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -99320,6 +99320,7 @@ self: {
        testHaskellDepends = [ base simple-cmd ];
        description = "Fedora repoquery tool";
        license = lib.licenses.gpl3Only;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "fdrq";
      }) {};
 
@@ -217448,7 +217449,6 @@ self: {
        ];
        description = "A tool to convert symbolic regression expressions into different formats";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "pandoc-symreg";
      }) {};
 
@@ -274310,9 +274310,7 @@ self: {
        ];
        description = "A general framework to work with Symbolic Regression expression trees";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "bench-srtree";
-       broken = true;
      }) {};
 
   "srv" = callPackage
