From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/79] haskellPackages: Restrict halide packages to linux
Date: Wed, 07 Jun 2023 10:47:17 +0000
Message-ID: <236431.patch.3780de2d515b@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431/commits/3780de2d515bae803de26545cf5891c211a9846b
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index b6049884138c..7ab41e1f90d9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -700,6 +700,8 @@ supported-platforms:
   gi-gtkosxapplication:                         [ platforms.darwin ]
   gtk-mac-integration:                          [ platforms.darwin ]
   gtk3-mac-integration:                         [ platforms.darwin ]
+  halide-haskell:                               [ platforms.linux ]
+  halide-JuicyPixels:                           [ platforms.linux ]
   hommage-ds:                                   [ platforms.windows ]
   hpapi:                                        [ platforms.linux ] # limited by pkgs.papi
   hsignal:                                      [ platforms.x86 ] # -msse2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7d545f3573e0..4881fe3a245c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -128210,6 +128210,7 @@ self: {
        testHaskellDepends = [ base halide-haskell hspec JuicyPixels ];
        description = "Integration between Halide and JuicyPixels";
        license = lib.licenses.bsd3;
+       platforms = lib.platforms.linux;
      }) {};
 
   "halide-arrayfire" = callPackage
@@ -128247,6 +128248,7 @@ self: {
        ];
        description = "Haskell bindings to Halide";
        license = lib.licenses.bsd3;
+       platforms = lib.platforms.linux;
      }) {Halide = null;};
 
   "halipeto" = callPackage
