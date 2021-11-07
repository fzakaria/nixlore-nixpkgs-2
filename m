From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Sun, 07 Nov 2021 07:56:12 +0000
Message-ID: <142641.c962567550@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-962567550
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann @rvl 

> To get rid of the eval error, adding it to dont-distribute-packages should suffice.

I took a look at this, and `hyper-haskell` isn't actually a Haskell package.  It's a top-level package in Nixpkgs that uses both electron and the Haskell package `hyper-haskell-server`.  `hyper-haskell-server` doesn't have a dependency on electron.

So adding the top-level `hyper-haskell` to our `dont-distribute-packages` won't do anything.  I guess either way, the top-level `hyper-haskell` would need to be removed from being explicitly listed in the `pkgs/top-level/release-haskell.nix` file until it is fixed.

I guess the only thing that needs to happen now is to unmark it as broken, since it is not really broken, just relying on unsecure packages:
https://github.com/NixOS/nixpkgs/pull/142641/commits/316dee019773144e26dcf333cfe67638bca28577#diff-97aee2d8fbd78b3a92ad7b817d312385ab692410fde89db4900c6cee6ed20e18R54
