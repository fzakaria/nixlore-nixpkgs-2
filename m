From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Overriding compiler causes duplicate GHCs on PATH
Date: Sun, 25 Oct 2020 03:04:24 +0000
Message-ID: <101580.c716086458@nixpkgs.nixlore.dev>
In-Reply-To: <101580@nixpkgs.nixlore.dev>
References: <101580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101580#issuecomment-716086458
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that you need to override `buildHaskellPackages` in addition to `ghc`:

https://github.com/NixOS/nixpkgs/blob/b37c1985a62ef9c1ea9fe0aba0029b8340b782a1/pkgs/top-level/haskell-packages.nix#L159-L163

I arrived at this guess by looking at the .drv file for `dhall` (well, actually I used the `Diff` package since it has less dependencies than `dhall`), and I saw that one GHC was pulled in by `nativeBuildInputs`, and the other GHC was pulled in by `depsBuildBuild`.

I don't know how things like `buildPackages`, `targetPackages`, etc work in nixpkgs (although I'd be really interested in learning about it if anyone knew any good resources), but I think that if you directly override the Haskell stuff in an overlay, `buildHaskellPackages` just gets overridden automatically.

The following derivation only references one GHC:

```nix
let
  myOverlay = final: prev: {
    haskell = prev.haskell // {
      packages = prev.haskell.packages // {
        ghc865 = prev.haskell.packages.ghc865.override {
          ghc = prev.haskell.compiler.ghc865.overrideAttrs (old: {
            x = 1;
          });
        };
      };
    };
  };

  # This is a checkout of nixpkgs at commit 598ffa1176.
  pkgs = import ~/git/nixpkgs {
    overlays = [ myOverlay ];
  };
in
  pkgs.haskell.packages.ghc865.Diff
```
