From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build with patched GHC fails
Date: Mon, 03 May 2021 16:57:01 +0000
Message-ID: <121604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121604
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I need to patch GHC to trace packages resolution.
I have a simple patch spreading Show instances and putStrLns
Patch is applied and first phase compilation goes well (I had to fix my type errors), but later nix-build process fails.

I plug my patch in following way
```
{
  pkgs ? import <nixpkgs> {}
}:
pkgs.stdenv.mkDerivation rec {
  pname = "withMyGhc";
  version = "0.1.0";

  src = ./.;

  myGhc = pkgs.haskellPackages.ghc.overrideAttrs (oldAttrs: rec {
    patches = oldAttrs.patches ++ [ ./trace-linker.patch ];
  });

  buildInputs = [
    myGhc
  ];

  configurePhase = ''
    echo My Configuration Phase.
    ghc --version
  '';

  buildPhase = ''
    ghc -o main HelloWorld.hs
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp main $out/bin
  '';
}

```
Tail of nix-build:

> Registering library for ghc-prim-0.6.1..
> ghc-cabal:
> '/nix/store/h4ishsax1jwrv3iq398n5k10iyr2y9ax-ghc-8.10.4/lib/ghc-8.10.4/bin/ghc-pkg'
> exited with an error:
> ghc-pkg: .:13:24:
> unexpected '_'
> expecting white space or end of input
>
> make[1]: *** [ghc.mk:974: install_packages] Error 1
> make: *** [Makefile:128: install] Error 2
> builder for '/nix/store/j57s5nsa249rxbqnd6jwa0mly564qwrg-ghc-8.10.4.drv' failed with exit code 2
>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121604
