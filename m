From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: pretty-simple static cross build broken
Date: Fri, 18 Jun 2021 11:21:30 +0000
Message-ID: <124284.c863966271@nixpkgs.nixlore.dev>
In-Reply-To: <124284@nixpkgs.nixlore.dev>
References: <124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124284#issuecomment-863966271
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar As far as I understand it the following might be worth mentioning as @facundominguez was able to faciliate the use of iserv/-proxy to achieve the TH challenge ?

>Here's my best attempt so far:
>
```nix
let crossPkgs = pkgs.pkgsCross.aarch64-multiplatform;
    haskellNix = import (builtins.fetchTarball https://github.com/input-output-hk/haskell.nix/archive/b406bb1d5bed581f651ae18a5d3ed07f47ace2b9.tar.gz) {};
    pkgs = import haskellNix.sources.nixpkgs haskellNix.nixpkgsArgs;
in
pkgs.mkShell {
  buildInputs = 
    [ pkgs.buildPackages.ghc-extra-packages.ghc8102.iserv-proxy.components.exes.iserv-proxy
      crossPkgs.ghc-extra-packages.ghc8102.remote-iserv.components.exes.remote-iserv
      crossPkgs.buildPackages.haskell-nix.compiler.ghc8102
      pkgs.buildPackages.qemu
    ];
} 
```

_Originally posted by @facundominguez in https://github.com/input-output-hk/haskell.nix/issues/868#issuecomment-709610947_
