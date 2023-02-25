From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sat, 25 Feb 2023 18:12:34 +0000
Message-ID: <205814.rc1117957905@nixpkgs.nixlore.dev>
In-Reply-To: <205814.rc1111228506@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.rc1111228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1117957905
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -485,7 +485,7 @@ rec {
>            builtins.genericClosure {
>              startSet = builtins.map (drv:
>                { key = drv.outPath; val = drv; }
> -            ) drvs;
> +            ) (builtins.filter (i: !builtins.isNull i) drvs);

yes, when it receives null it chokes so we need to filter it out, as mentioned in my other comment some derivations like gi-gmodule have a dependency set to null which means this function will error without this change.
