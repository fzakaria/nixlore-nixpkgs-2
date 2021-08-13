From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Fri, 13 Aug 2021 04:19:17 +0000
Message-ID: <133621.c898180260@nixpkgs.nixlore.dev>
In-Reply-To: <133621@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#issuecomment-898180260
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also touched the versions and added myself to maintainers. should all of this happen in configuration-common.nix?

The way we normally do it is to have one file that is just the output of running `cabal2nix`, with no manual changes.  `pkgs/development/misc/haskell/hasura/graphql-engine/default.nix` might be similar to something like this.

Then this file is imported in `pkgs/development/haskell-modules/non-hackage-packages.nix`.  At this point the package becomes mostly a normal package in our Nixpkgs Haskell package set.

If you want to add maintainers or patches, you should do it in either `pkgs/development/haskell-modules/configuration-common.nix` or `configuration-nix.nix`, similar to the normal Haskell packages.

Some Haskell packages then have a separate file somewhere under `pkgs/` that makes other changes or does things like `justStaticExecutables`.

For instance, if you look at `spago`, it is basically setup like this.  It is not on Hackage, so a file generated with `cabal2nix` is in `pkgs/development/tools/purescript/spago/spago.nix`.  This is then imported in `pkgs/development/haskell-modules/non-hackage-packages.nix`.  Some things are fixed in `pkgs/development/haskell-modules/configuration-nix.nix`.  Then there is a file `pkgs/development/tools/purescript/spago/default.nix` that adds some more things (like tests, maintainers, etc).  This is the file that is then imported in `pkgs/top-level/all-packages.nix`.  I'd suggest trying to lay out hasura similarly.

Spago also has an update script at `pkgs/development/tools/purescript/spago/update.sh`.  This makes it easy for anyone to bump the spago version without having to figure out how to manually run `cabal2nix`.  If possible, I'd recommend you try to make something similar for Hasura.  Although not having an update script won't prevent this PR from being merged in.

> touched the versions

In general, the versions should be figured out when you run `cabal2nix`.  I'd be surprised if you had to update them manually.

> I don't know anyone upstream. the issue tracker seems pretty "full" But I can try to find an issue or create one if I can't find one.

If you could create an issue, that would be a big help.  It would at least let them know that it is harder for distros to package their software if they don't make releases to Hackage.
