From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sun, 19 Feb 2023 12:37:33 +0000
Message-ID: <205814.rc1111228506@nixpkgs.nixlore.dev>
In-Reply-To: <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.patch.cd0bfaf0c6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1111228506
X-GitHub-Login: sternenseemann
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

Is this necessary?
