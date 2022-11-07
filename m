From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hledger_1_27_1 doesn't build
Date: Mon, 07 Nov 2022 09:42:37 +0000
Message-ID: <200000.c1305344850@nixpkgs.nixlore.dev>
In-Reply-To: <200000@nixpkgs.nixlore.dev>
References: <200000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200000#issuecomment-1305344850
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a workaround:

```patch
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8e0ca37c4a2a..575951ac5aca 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -140465,7 +140465,7 @@ self: {
   "hledger_1_27_1" = callPackage
     ({ mkDerivation, aeson, ansi-terminal, base, breakpoint, bytestring
      , cmdargs, containers, data-default, Decimal, Diff, directory
-     , extra, filepath, githash, hashable, haskeline, hledger-lib, lucid
+     , extra, filepath, githash, hashable, haskeline, hledger-lib_1_27_1, lucid
      , math-functions, megaparsec, microlens, mtl, process, regex-tdfa
      , safe, shakespeare, split, tabular, tasty, temporary, terminfo
      , text, time, timeit, transformers, unordered-containers
@@ -140480,7 +140480,7 @@ self: {
        libraryHaskellDepends = [
          aeson ansi-terminal base breakpoint bytestring cmdargs containers
          data-default Decimal Diff directory extra filepath githash hashable
-         haskeline hledger-lib lucid math-functions megaparsec microlens mtl
+         haskeline hledger-lib_1_27_1 lucid math-functions megaparsec microlens mtl
          process regex-tdfa safe shakespeare split tabular tasty temporary
          terminfo text time timeit transformers unordered-containers
          utf8-string utility-ht wizards
@@ -140488,7 +140488,7 @@ self: {
        executableHaskellDepends = [
          aeson ansi-terminal base breakpoint bytestring cmdargs containers
          data-default Decimal directory extra filepath githash haskeline
-         hledger-lib math-functions megaparsec microlens mtl process
+         hledger-lib_1_27_1 math-functions megaparsec microlens mtl process
          regex-tdfa safe shakespeare split tabular tasty temporary terminfo
          text time timeit transformers unordered-containers utf8-string
          utility-ht wizards
@@ -140496,7 +140496,7 @@ self: {
        testHaskellDepends = [
          aeson ansi-terminal base breakpoint bytestring cmdargs containers
          data-default Decimal directory extra filepath githash haskeline
-         hledger-lib math-functions megaparsec microlens mtl process
+         hledger-lib_1_27_1 math-functions megaparsec microlens mtl process
          regex-tdfa safe shakespeare split tabular tasty temporary terminfo
          text time timeit transformers unordered-containers utf8-string
          utility-ht wizards
-- 
2.38.1
```
