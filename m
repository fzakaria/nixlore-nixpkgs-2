From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package cryptonite breaks with static RTS
Date: Thu, 29 Jul 2021 08:03:24 +0000
Message-ID: <131652.c888894506@nixpkgs.nixlore.dev>
In-Reply-To: <131652@nixpkgs.nixlore.dev>
References: <131652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131652#issuecomment-888894506
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I'm using to reproduce the error:
```nix
# file shell.nix
{  sources ? import ./../../nix/sources.nix }:
with { overlay = _: pkgs:
    { niv = (import sources.niv {}).niv;
    };
  };
let
   nixpkgs = sources."nixpkgs-haskell-updates";

   pkgs = import nixpkgs {
     overlays = [
  (self: super: {
   haskell = self.lib.recursiveUpdate super.haskell
    { compiler.ghc884 =
      (super.haskell.compiler.ghc884.override
        { enableRelocatedStaticLibs = true;
          enableIntegerSimple = true;
          enableShared = false;
        }).overrideAttrs (old:
        { preConfigure = ''
            ${old.preConfigure or ""}
            echo "GhcLibHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk
            echo "GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk
          '';
        });
      packages.ghc884 =
      (super.haskell.packages.ghc884.override
        (old: { overrides = super.lib.composeExtensions (old.overrides or (_: _: {})) (hself: hsuper: rec {
        mkDerivation = args: hsuper.mkDerivation (args // {
          doCheck = false;
          doHaddock = false;
          enableLibraryProfiling = false;
        });
        });
      }));
    };
  })
    ]; config = {};
  };
in pkgs.mkShell {
  buildInputs = with pkgs.haskell.packages.ghc884; with pkgs.haskell.compiler.ghc884; [
    cryptonite
  ];
}
```
Calling
```console
NIX_PATH=nixpkgs=http://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz nix-shell --builders 'ssh-ng://nixos-shell' --argstr system x86_64-linux --show-trace --max-jobs 0
```
leads to ([full log here](https://paste.c-net.org/0wulvn1rye8v))
>Setup: Encountered missing or private dependencies:
integer-gmp -any
>
>builder for '/nix/store/7xvmdd1i7ck8knk0i74hjk7q6jjj545c-cryptonite-0.29.drv' failed with exit code 1
error: build of '/nix/store/7xvmdd1i7ck8knk0i74hjk7q6jjj545c-cryptonite-0.29.drv' on 'ssh-ng://nixos-shell' failed: builder for '/nix/store/7xvmdd1i7ck8knk0i74hjk7q6jjj545c-cryptonite-0.29.drv' failed with exit code 1
builder for '/nix/store/7xvmdd1i7ck8knk0i74hjk7q6jjj545c-cryptonite-0.29.drv' failed with exit code 1
error: build of '/nix/store/7xvmdd1i7ck8knk0i74hjk7q6jjj545c-cryptonite-0.29.drv' failed
