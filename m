From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sat, 15 Aug 2020 13:15:19 +0000
Message-ID: <95425.c674395195@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674395195
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run the binary result/bin/haskell-language-server on any valid haskell file, it gives some error on parsing

Unfortunately I cannot reproduce this on e5e749869fea79a77eb393742e66b60eebec83c2, `haskell-language-server` runs perfectly fine there in a 20.09 VM (using `glibc231`).

I also had to build the package myself today (probably because of the haskell updates from last night that aren't completely built by Hydra) and `haskell.packages.ghc883.haskell-language-server` resulted in `/nix/store/f20kn5gb9ms6b5vlby6mb64vvq59d11s-haskell-language-server-0.2.2.0`.

Perhaps the issue will disappear on a newer `nixpkgs` revision where you get a `haskell-language-server` linked against the proper `libc`? AFAIK undefined symbols should already break when linking the executable so trying to use the package from a newer `nixpkgs` rev may fix this.
