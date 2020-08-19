From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcHEAD: Mark "exceptions" as a core library
Date: Wed, 19 Aug 2020 07:01:50 +0000
Message-ID: <95788.c675891781@nixpkgs.nixlore.dev>
In-Reply-To: <95788@nixpkgs.nixlore.dev>
References: <95788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95788#issuecomment-675891781
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, https://gitlab.haskell.org/ghc/ghc/-/wikis/commentary/libraries/version-history seems to indicate that it is a boot library even with GHC-8.10.

Do we need to add this to the `configuration-ghc8.10.nix` file as well?

```console
$ nix-shell -I nixpkgs=./. -p haskell.compiler.ghc8101 --run 'ghc-pkg list | grep exception'
    exceptions-0.10.4
```
