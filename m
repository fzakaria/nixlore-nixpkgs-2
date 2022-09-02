From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm: move makeWrapper to nativeBuildInputs
Date: Fri, 02 Sep 2022 16:15:54 +0000
Message-ID: <189485.patch.50267debced8@nixpkgs.nixlore.dev>
In-Reply-To: <189485@nixpkgs.nixlore.dev>
References: <189485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189485/commits/50267debced8c28947757b731e2f229ff8eb524f
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partially addresses https://github.com/NixOS/nixpkgs/issues/188296
and moves us closer towards working cross compilation
---
 pkgs/development/compilers/elm/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index ba98648a8a95..dd84c842a7fa 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -10,7 +10,7 @@ let
   hsPkgs = self: pkgs.haskell.packages.ghc8107.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
     let elmPkgs = rec {
-      elm = overrideCabal (drv: {
+      elm = (overrideCabal (drv: {
         # sadly with parallelism most of the time breaks compilation
         enableParallelBuilding = false;
         preConfigure = fetchElmDeps {
@@ -18,7 +18,6 @@ let
           elmVersion = drv.version;
           registryDat = ./registry.dat;
         };
-        buildTools = drv.buildTools or [] ++ [ makeWrapper ];
         jailbreak = true;
         postInstall = ''
           wrapProgram $out/bin/elm \
@@ -29,7 +28,13 @@ let
         homepage = "https://elm-lang.org/";
         license = licenses.bsd3;
         maintainers = with maintainers; [ domenkozar turbomack ];
-      }) (self.callPackage ./packages/elm.nix { });
+      }) (self.callPackage ./packages/elm.nix { })).overrideAttrs(drv:
+        {
+          # nativeBuildInputs are required to avoid issues with cross compilation described in https://github.com/NixOS/nixpkgs/issues/188296
+          # We can't do this in overrideCabal thus this workaround.
+          nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ makeWrapper ];
+        }
+      );
 
       /*
       The elm-format expression is updated via a script in the https://github.com/avh4/elm-format repo:
