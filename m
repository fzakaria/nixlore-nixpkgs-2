From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Sun, 23 Jul 2023 09:37:31 +0000
Message-ID: <243619.c1646793926@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1646793926
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs I have split this into 11 separate (hopefully atomic) commits.

I've also spent much of my week trying to compile GHC 9.6.2 natively on RISC-V using an unregisterised GHC 9.4.5 cross-compiled using these changes, and I've figured out what it takes.

```nix
pkgs.haskell.compiler.ghc962.override (old: rec {
  bootPkgs = pkgs.haskell.packages.ghc945.override {
    buildHaskellPackages = bootPkgs;

    ghc = let
      passthru = {
        targetPrefix = "";
        enableShared = false;
        hasHaddock = false;

        llvmPackages = pkgs.llvmPackages_12;

        haskellCompilerName = "ghc-9.4.5";
      };
    in passthru // {
      version = "9.4.5";

      outPath = builtins.storePath boot/ghc;

      inherit passthru;

      meta = {
        license = lib.licenses.bsd3;
        platforms = [ "riscv64-linux" ];
      };
    };

    overrides = self: super: {
      mkDerivation = args: super.mkDerivation ({
        enableLibraryProfiling = false;
      } // args);

      # These test suites don't compile with boot GHC
      alex = pkgs.haskell.lib.compose.dontCheck super.alex;
      data-array-byte = pkgs.haskell.lib.compose.dontCheck super.data-array-byte;
      doctest = pkgs.haskell.lib.compose.dontCheck super.doctest;
      hashable = pkgs.haskell.lib.compose.dontCheck super.hashable;
      optparse-applicative = pkgs.haskell.lib.compose.dontCheck super.optparse-applicative;
      QuickCheck = pkgs.haskell.lib.compose.dontCheck super.QuickCheck;
      temporary = pkgs.haskell.lib.compose.dontCheck super.temporary;
      vector = pkgs.haskell.lib.compose.dontCheck super.vector;
    };
  };
})
```

And I needed to patch Nixpkgs so that Hadrian wouldn't try to use RTS flags only supported by the threaded runtime.
I couldn't work out how to do this with `override`/`overrideAttrs`.

```patch
diff --git a/pkgs/development/tools/haskell/hadrian/default.nix b/pkgs/development/tools/haskell/hadrian/default.nix
index 5911c34982b..da4d194e220 100644
--- a/pkgs/development/tools/haskell/hadrian/default.nix
+++ b/pkgs/development/tools/haskell/hadrian/default.nix
@@ -29,6 +29,8 @@ mkDerivation {
     # Additionally we need to recompile it on every change of UserSettings.hs.
     # See https://gitlab.haskell.org/ghc/ghc/-/merge_requests/1190
     "-O0"
+    # Don't use threaded-only RTS flags at runtime
+    "-f-threaded"
   ];
   isLibrary = false;
   isExecutable = true;
```

I'd like to make it possible to use a non-threaded GHC to build GHC, but I'm not sure how. Should it be as above? Should it be an overridable option to GHC which is propagated to Hadrian? Should it be a flag on GHC derivations similar to `hasHaddock`? Anyway, that's a change for another PR.
