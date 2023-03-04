From: "Hofer-Julian" <Hofer-Julian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable dataframe support in nushell
Date: Sat, 04 Mar 2023 08:56:48 +0000
Message-ID: <210646.c1454668779@nixpkgs.nixlore.dev>
In-Reply-To: <210646@nixpkgs.nixlore.dev>
References: <210646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210646#issuecomment-1454668779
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

Sounds good, maybe with the exception that most other packages with a "full" variant still follow kebab-case.
So probably `nushell-full` instead of `nushellFull`
