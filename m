From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.functor-combinators: unbreak
Date: Mon, 11 Oct 2021 23:12:36 +0000
Message-ID: <141278.rc726627687@nixpkgs.nixlore.dev>
In-Reply-To: <141278.patch.dea3e6b6bc59@nixpkgs.nixlore.dev>
References: <141278@nixpkgs.nixlore.dev> <141278.patch.dea3e6b6bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141278#discussion_r726627687
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -98850,7 +98850,6 @@ self: {
>         description = "Tools for functor combinator-based program design";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;

Did you edit this file yourself?  This `hydraPlatforms` line has to be removed as well, otherwise Hydra won't build the package (and you won't be able to get it from the cache).

In the future, after removing something from ` pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` you should be able to regenerate `pkgs/development/haskell-modules/hackage-packages.nix` with a command like:

```console
$ ./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
