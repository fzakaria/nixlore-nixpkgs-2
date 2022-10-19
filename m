From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell development shells are not very useful
Date: Wed, 19 Oct 2022 13:15:42 +0000
Message-ID: <196753.c1283997463@nixpkgs.nixlore.dev>
In-Reply-To: <196753@nixpkgs.nixlore.dev>
References: <196753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196753#issuecomment-1283997463
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier Maybe you could be more specific in what you're trying to do and what is failing?

Here's an example of using a development shell for a Haskell package:

```console
$ nix develop .#haskellPackages.termonad.env
$ nix-shell -I nixpkgs=./. -p cabal-install
$ cabal get termonad-4.2.0.1
$ cd termonad-4.2.0.1/
$ cabal build
```

This works for me (and Termonad is somewhat of a complicated package to build, since it needs many system dependencies).

A couple things to note here:

- When jumping into a development shell for a Haskell package, you'll likely want to use `haskellPackages.foo.env`, not `haskellPackages.foo`.
- The development environment for a Haskell package doesn't pull in cabal-install, because cabal-install isn't a required dependency.  You can build Haskell packages without `cabal-install`.  Also, `cabal-install` is one of those Haskell dev tools that generally works with multiple compiler versions, so it is often safe to install `cabal-install` globally.
- In practice, almost no one uses `haskellPackages.foo.env`, but instead functions like `haskellPackages.developPackage` or `haskellPackages.shellFor`.
