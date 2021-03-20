From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.niv: Try to fix build
Date: Sat, 20 Mar 2021 11:41:47 +0000
Message-ID: <117023.c803295873@nixpkgs.nixlore.dev>
In-Reply-To: <117023@nixpkgs.nixlore.dev>
References: <117023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117023#issuecomment-803295873
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth trying `overrideScope` (compilation still running on my machine…):

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7d71b9e77a1..70f38b3e7f9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -946,9 +946,9 @@ self: super: {
 
   # Generate shell completion.
   cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" super.cabal2nix;
-  niv = generateOptparseApplicativeCompletion "niv" (super.niv.override ({
-   # Needs override because of: https://github.com/nmattia/niv/issues/312
-   optparse-applicative = super.optparse-applicative_0_15_1_0;
+  niv = generateOptparseApplicativeCompletion "niv" (super.niv.overrideScope (self: super: {
+    # Needs override because of: https://github.com/nmattia/niv/issues/312
+    optparse-applicative = super.optparse-applicative_0_15_1_0;
   }));
   ormolu = generateOptparseApplicativeCompletion "ormolu" super.ormolu;
   stack = generateOptparseApplicativeCompletion "stack" super.stack;
```
