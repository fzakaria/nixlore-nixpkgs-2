From: "Hofer-Julian" <Hofer-Julian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable dataframe support in nushell
Date: Sun, 05 Mar 2023 09:54:14 +0000
Message-ID: <210646.c1455041972@nixpkgs.nixlore.dev>
In-Reply-To: <210646@nixpkgs.nixlore.dev>
References: <210646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210646#issuecomment-1455041972
X-GitHub-Login: Hofer-Julian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, ideally there would be an easy way to opt into dataframes. I am not familiar enough with Nix to know if there is a good way to do this, or if there should be a second package `nushell-df`.
> 
> Great idea on the second package!
> 
> For users that are using `nix-env` or similar and are used to being able to install programs in the same way they would with `apt`/`brew`/etc, I would suggest having a `nushell` and `nushellFull` similar to how `git.gitAndTools` exposes `git` as well as `gitFull`.
> 
> As a user of home-manager, ideally it would be easy for me to override the parameters to the nushell package, so I would suggest exposing the cargo-features directly instead of using binary flags.
> 
> ```nix
> { pkgs, ... }:
> {
>   programs.nushell = {
>     enable = true;
>     package = pkgs.nushell.override { cargoFeatures = ["dataframe"]; };
>   };
> }
> ```
> 
> You could imagine the derivation starting with something like this:
> 
> ```nix
> { cargoFeatures ? ["default"]
> , ...
>  }:
> {
>   # ...
> }
> ```

I see that this has now been covered by https://github.com/NixOS/nixpkgs/pull/218030
Not sure, though, how to modify the home-manager entry to get the dataframe plugin.

EDIT: seems like this does the trick:
```nix
{ pkgs, ... }:
{
   programs.nushell = {
    enable = true;
    package = pkgs.nushell.override { additionalFeatures = (p: p ++ ["dataframe"]); };
  };
}
```
