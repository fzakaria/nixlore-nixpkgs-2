From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch GHC 9.0.2 and GHC 9.2.1 to bignum-native
Date: Wed, 26 Jan 2022 13:20:27 +0000
Message-ID: <156835.c1022190936@nixpkgs.nixlore.dev>
In-Reply-To: <156835@nixpkgs.nixlore.dev>
References: <156835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156835#issuecomment-1022190936
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `ghcHEAD` also seems broken so that explains why copying still ends up with something broken
```
moritz@adjunction ~/c/nixpkgs (bignum-native)> NIX_PATH=nixpkgs=. nix-shell -p 'pkgs.haskell.packages.native-bignum.ghcHEAD.ghcWithPackages(pkgs: [])' --command "ghc-pkg list | grep gmp"
    integer-gmp-1.1
```
Did this use to work correctly?
