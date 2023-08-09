From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 11:25:34 +0000
Message-ID: <243619.c1671147388@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-1671147388
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can via `release-cross.nix`.

To clarify, one option would be to use `release-cross.nix` which [tests](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk) the `master` branch and add it here:

https://github.com/NixOS/nixpkgs/blob/a14013769370b021e23200e7199d8cfaeb97098a/pkgs/top-level/release-cross.nix#L45-L50

The question is of course if this makes sense for all platforms `gnuCommon` is applied to.

Alternatively we can make a new section in `release-haskell.nix` which [tests](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates) the `haskell-updates` branch. We tests some obscure GHC variants there already and it is monitored more closely by the Haskell maintainers, so probably a better fit. Also changes usually go through haskell-updates first…
