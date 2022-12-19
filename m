From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Mon, 19 Dec 2022 22:54:03 +0000
Message-ID: <205814.c1358519379@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1358519379
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it probably is worth investigating why it has more dependencies or at least why they aren't automatically picked up.

Just wanted to say that I thought we should probably hold off on merging this until we figure this out.  It is somewhat concerning that the `gi-*` packages don't need these explicit overrides on ghc92, but they do on ghc94.  I'm interested if there is some sort of bug in our tooling that makes this necessary.

> in which directory is the code for determining the build dependencies of a package?

The actual derivations for a Haskell package are in https://github.com/NixOS/nixpkgs/blob/db01e7b2207e0de45d9c346036f22322495ab249/pkgs/development/haskell-modules/hackage-packages.nix (and you should be able to grep for things like `"gi-gtk"` and confirm that all system-level dependencies are passed correctly), and then there are various overrides in other files in that directory, most notably https://github.com/NixOS/nixpkgs/blob/db01e7b2207e0de45d9c346036f22322495ab249/pkgs/development/haskell-modules/configuration-common.nix and https://github.com/NixOS/nixpkgs/blob/db01e7b2207e0de45d9c346036f22322495ab249/pkgs/development/haskell-modules/configuration-nix.nix.

The `hackage-packages.nix` file gets created with the tool https://github.com/NixOS/cabal2nix/tree/master/cabal2nix/hackage2nix, which is basically a wrapper around `cabal2nix`.

You can play around with `cabal2nix` on the CLI with a command like:

```console
$ nix-shell -p cabal2nix --command 'cabal2nix cabal://gi-gtk'
```
