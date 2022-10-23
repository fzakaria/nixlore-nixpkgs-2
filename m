From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Remove the quadratic behavior in haskellPackages.ghcWithPackages
Date: Sun, 23 Oct 2022 21:44:40 +0000
Message-ID: <194391.c1288207946@nixpkgs.nixlore.dev>
In-Reply-To: <194391@nixpkgs.nixlore.dev>
References: <194391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194391#issuecomment-1288207946
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this breaks my dev shell, and I'm not sure how to fix it.
```nix
{ pkgs ? import <nixpkgs> {},
  ghc ? pkgs.haskell.packages.ghc924,
llvm ? pkgs.llvmPackages_13.llvm,
}:

with pkgs;

let
  ghc' = ghc.ghcWithPackages(ps: with ps; [
haskell-language-server cabal-install
profiterole profiteur 
ghc
  ]);
in
pkgs.stdenv.mkDerivation {
  name = "cosmothought";
  nativeBuildInputs = [pkg-config pcre];
  buildInputs = [
    zlib icu ncurses.dev llvm icu racket pcre haskellPackages.alex haskellPackages.happy
    bzip2 ghc'
    ];
  shellHook = "eval $(egrep ^export ${ghc'}/bin/ghc)";
}

```
The last few lines of the trace are:
```fish
❯ nix-shell --show-trace
error: attribute 'outPath' missing

       at /nix/store/r2v7sig14g93wwf6ljr0jb0q1v2d1ngh-nixpkgs/nixpkgs/lib/deprecated.nix:171:15:

          170|       startSet = builtins.map (x: {
          171|         key = x.outPath;
             |               ^
          172|         val = x;

       … while evaluating 'closePropagationFast'

       at /nix/store/r2v7sig14g93wwf6ljr0jb0q1v2d1ngh-nixpkgs/nixpkgs/lib/deprecated.nix:168:26:

          167|   # See https://github.com/NixOS/nixpkgs/pull/194391 for details.
          168|   closePropagationFast = list:
             |                          ^
          169|     builtins.map (x: x.val) (builtins.genericClosure {

       … from call site

       at /nix/store/r2v7sig14g93wwf6ljr0jb0q1v2d1ngh-nixpkgs/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:57:57:

           56|   packageCfgDir = "${libDir}/package.conf.d";
           57|   paths         = lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages);
             |                                                         ^
           58|   hasLibraries  = lib.any (x: x.isHaskellLibrary) paths;

       … while evaluating anonymous lambda

       at /nix/store/r2v7sig14g93wwf6ljr0jb0q1v2d1ngh-nixpkgs/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:17:1:

           16| #   (hpkgs: [ hpkgs.mtl hpkgs.lens ])
           17| selectPackages:
             | ^
           18|

       … from call site

       at /home/spacekitteh/code/cosmothought/shell.nix:11:10:

           10| let
           11|   ghc' = ghc.ghcWithPackages(ps: with ps; [
             |          ^
```
