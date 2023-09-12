From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mpi-hs*: fix mpich vs openmpi linking
Date: Tue, 12 Sep 2023 10:20:14 +0000
Message-ID: <254564.rc1322815165@nixpkgs.nixlore.dev>
In-Reply-To: <254564.rc1321691265@nixpkgs.nixlore.dev>
References: <254564@nixpkgs.nixlore.dev> <254564.rc1321691265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254564#discussion_r1322815165
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1329,4 +1329,23 @@ self: super: builtins.intersectAttrs super {
> [...]
> +      executableSystemDepends = [ pkgs.mpi ];
> +      testSystemDepends = with pkgs; [ mpi openssh mpiCheckPhaseHook ];
> +      extraLibraries = [ pkgs.mpi ];
> +      configureFlags = [
> +        "--extra-include-dirs=${pkgs.mpi}/include"
> +        "--extra-lib-dirs=${pkgs.mpi}/lib"
> +        "-fopenmpi-debian" # This links against "-lmpi" and also works for MPICH
> +      ];

While writing the PR upstream I've tried to nixify the mpi-hs repo directly and the best solution I've could come up with so far was something like this:

```nix
{ mkDerivation
, pkg-config
, base
, bytestring
, c2hs
, lib
, monad-loops
, mpi
, mpiCheckPhaseHook
, openssh
}:
mkDerivation {
  pname = "mpi-hs";
  version = "0.7.2.0";
  src = lib.cleanSource ./..;
  isLibrary = true;
  isExecutable = true;
  buildTools = [ pkg-config ];
  pkg-configDepends = [ mpi ];
  libraryHaskellDepends = [ base bytestring monad-loops ];
  libraryToolDepends = [ c2hs ];
  executableHaskellDepends = [ base ];
  executableSystemDepends = [ mpi ];
  testHaskellDepends = [ base monad-loops ];
  testSystemDepends = [ openssh mpi mpiCheckPhaseHook] ;
  homepage = "https://github.com/eschnett/mpi-hs#readme";
  description = "MPI bindings for Haskell";
  license = lib.licenses.asl20;
}
```
(manually edited result of `cabal2nix`. But currently I've no idea how to do something like this in the nixpkgs infrastructure :grimacing:
