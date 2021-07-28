From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package cryptonite breaks with static RTS
Date: Wed, 28 Jul 2021 06:43:35 +0000
Message-ID: <131652.c888055012@nixpkgs.nixlore.dev>
In-Reply-To: <131652@nixpkgs.nixlore.dev>
References: <131652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131652#issuecomment-888055012
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise this is the overlay I'm using:

```nix
self: super: {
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
  }
```

> 
> When building cryptonite (used by neuron) with ghc884
> Note that my overlay is overriding GHC 8.10, so it won't have any effect here. I've tried to build it using GHC 8.8.4 on both on NixOS 21.05 and unstable and see no error: $ nix build -f channel:nixos-unstable haskell.packages.ghc884.cryptonite result → /nix/store/saxm51gx0vqjmzx1rk1xdmvqs9zqmwcg-cryptonite-0.28 $ nix build -f channel:nixos-21.05 haskell.packages.ghc884.cryptonite result → /nix/store/r8sk1m71b5g3jgvglp3x8pdgc0w21bw0-cryptonite-0.29

The issue is on a different end then so I'm preparing a minimal example of my environment. Thanks so far.
