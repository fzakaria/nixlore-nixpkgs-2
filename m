From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20210504 -> 9.3.20210806
Date: Wed, 11 Aug 2021 04:29:12 +0000
Message-ID: <133309.c896491776@nixpkgs.nixlore.dev>
In-Reply-To: <133309@nixpkgs.nixlore.dev>
References: <133309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133309#issuecomment-896491776
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir Thanks for following up.

On our build reports, it looks like `haskell.compiler.ghcHEAD` is just timing out on Darwin: 

https://github.com/cdepillabout/nix-haskell-updates-status/blob/48be9e27c81bc436abc012fe4d050eed440a768f/README.md

If you click through, you can find the job that is timing out:

https://hydra.nixos.org/build/149762652

I took a quick look at this, and I think this is happening because the derivation for ghcHEAD doesn't have `meta.timeout` set, while the other GHCs derivations do.

ghcHEAD:

https://github.com/NixOS/nixpkgs/blob/c84e14dc3e4ff4438bb2bbc5b0fb4c6258c8a1e4/pkgs/development/compilers/ghc/head.nix#L310-L317

ghc901:

https://github.com/NixOS/nixpkgs/blob/c84e14dc3e4ff4438bb2bbc5b0fb4c6258c8a1e4/pkgs/development/compilers/ghc/9.0.1.nix#L293-L303

I fixed this by adding the `timeout =` line to the ghcHEAD derivation as well in https://github.com/NixOS/nixpkgs/pull/133422/commits/2d1b5aa1fe72ef401a91e2e8408a939be5c1b238 on https://github.com/NixOS/nixpkgs/pull/133422.

Hopefully this should cause the timeout to not happen anymore.
