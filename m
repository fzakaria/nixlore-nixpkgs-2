From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcHEAD: Mark "exceptions" as a core library
Date: Wed, 19 Aug 2020 06:40:00 +0000
Message-ID: <95788.c675883363@nixpkgs.nixlore.dev>
In-Reply-To: <95788@nixpkgs.nixlore.dev>
References: <95788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95788#issuecomment-675883363
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir Do you know of some library that I can try compiling that uses `exceptions` and compiles correctly with ghcHEAD?

I want to test that setting `exceptions` to `null` actually works for compiling libraries (well, at least one library) that depend on it.

I don't think `ghcHEAD` is widely used, so breaking it is not the worst thing in the world, but I guess it is better to be safe than sorry.

--------------------------------------

Also, I've confirmed that `exceptions` is actually a boot library.  The following is on the current `haskell-updates` branch (commit 0e2ed7a75a4f):

``` console
$ nix-shell -I nixpkgs=./. -p haskell.compiler.ghcHEAD --run 'ghc-pkg list | grep exception'
    exceptions-0.10.4
```
