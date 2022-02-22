From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 12:49:28 +0000
Message-ID: <160733.c1047763837@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1047763837
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann So with the elm:

 - explicit ghc version works just fine on top of master https://github.com/NixOS/nixpkgs/pull/161360
 - when rebased on top of this branch there is an issue with attoparsec - I think the simplest way to solve this would be to include old version
 
 
This is complete patch for this branch which overrides attoparsec just for elmPackages. We can consider including this in haskellPackages if this problem is more common.


**hotfix**
```patch
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 149d8115054..e9733a8b7ae 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -7,9 +7,39 @@ let
 
   fetchElmDeps = pkgs.callPackage ./fetchElmDeps.nix { };
 
-  hsPkgs = self: pkgs.haskellPackages.override {
+  hsPkgs = self: pkgs.haskell.packages.ghc8107.override {
     overrides = self: super: with pkgs.haskell.lib.compose; with lib;
     let elmPkgs = rec {
+      attoparsec = with self;
+        callPackage
+          ({ mkDerivation, array, base, bytestring, case-insensitive
+          , containers, criterion, deepseq, directory, filepath, ghc-prim
+          , http-types, parsec, QuickCheck, quickcheck-unicode, scientific
+          , tasty, tasty-quickcheck, text, transformers, unordered-containers
+          , vector
+          }:
+          mkDerivation {
+            pname = "attoparsec";
+            version = "0.13.2.5";
+            sha256 = "0vv88m5m7ynjrg114psp4j4s69f1a5va3bvn293vymqrma7g7q11";
+            revision = "2";
+            editedCabalFile = "1syz7hf2h8c8vwqniymblnyciwqh4hvflfp1h0ywg7ad8q4gqr0v";
+            libraryHaskellDepends = [
+              array base bytestring containers deepseq ghc-prim scientific text
+              transformers
+            ];
+            testHaskellDepends = [
+              array base bytestring deepseq QuickCheck quickcheck-unicode
+              scientific tasty tasty-quickcheck text transformers vector
+            ];
+            benchmarkHaskellDepends = [
+              array base bytestring case-insensitive containers criterion deepseq
+              directory filepath ghc-prim http-types parsec scientific text
+              transformers unordered-containers vector
+            ];
+            description = "Fast combinator parsing for bytestrings and text";
+            license = lib.licenses.bsd3;
+          }) {};
       elm = overrideCabal (drv: {
         # sadly with parallelism most of the time breaks compilation
         enableParallelBuilding = false;
@@ -200,4 +230,3 @@ in lib.makeScope pkgs.newScope (self: with self; {
       inherit (nodePkgs) elm-doc-preview elm-live elm-upgrade elm-xref elm-analyse elm-git-install;
     })
   )
-
```
