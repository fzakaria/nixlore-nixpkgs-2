From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 8.6.5 binary source URL has changed
Date: Wed, 05 May 2021 14:15:14 +0000
Message-ID: <121804.c832723538@nixpkgs.nixlore.dev>
In-Reply-To: <121804@nixpkgs.nixlore.dev>
References: <121804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121804#issuecomment-832723538
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the following overlay as a workaround:
```nix
let
  overlay = self: super:
    let
      ghc865 = super.haskell.compiler.ghc865Binary;
    in {
      haskell = super.haskell // {
        compiler = super.haskell.compiler // {
          ghc865Binary = ghc865.overrideAttrs (old: {
            src = ghc865.src.overrideAttrs (old2: {
              urls = [
                "https://downloads.haskell.org/ghc/8.6.5/ghc-8.6.5-x86_64-fedora27-linux.tar.xz"
              ];
            });
          });
        };
      };
    };
  pkgs = import <nixpkgs> { overlays = [ overlay ]; };
in
  pkgs.ghc
```
