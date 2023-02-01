From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixui depends on out of life node 10
Date: Wed, 01 Feb 2023 17:11:26 +0000
Message-ID: <156310.c1412416343@nixpkgs.nixlore.dev>
In-Reply-To: <156310@nixpkgs.nixlore.dev>
References: <156310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156310#issuecomment-1412416343
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~this sucks : /~~
~~i need nodejs-10 for [frida-gum](https://github.com/frida/frida-gum) ...~~
i need libv8-10.6.122 or later, which is provided by nodejs-19_x

nodejs.version != libv8.version
https://nodejs.org/en/download/releases/

workaround for nodejs-10 = libv8-6
https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=nodejs

latest version in cache.nixos.org is nodejs-10.24.0

```nix

let
  # nodejs-10_x was removed in https://github.com/NixOS/nixpkgs/pull/175637
  # https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=nodejs
  nodejs-10_x = (import (builtins.fetchTarball {
    url = let
      #rev = "bf972dc380f36a3bf83db052380e55f0eaa7dcb6"; # 10.24.1
      rev = "a765beccb52f30a30fee313fbae483693ffe200d"; # 10.24.0
    in "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
  }) {}).nodejs-10_x;
in
```

`nodejs-10_x` was removed in #175637 

problem: the old [buildNodejs](https://github.com/helsinki-systems/nixpkgs/blob/a765beccb52f30a30fee313fbae483693ffe200d/pkgs/development/web/nodejs/nodejs.nix) does not produce `nodejs-10_x.libv8` so im back at square 1 = build nodejs-10 from source:
`git revert 0bb082468894c28356f60aa647536bc2d353af89`
