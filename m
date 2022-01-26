From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 09:58:12 +0000
Message-ID: <156663.rc792474165@nixpkgs.nixlore.dev>
In-Reply-To: <156663.rc792228894@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev> <156663.rc792228894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#discussion_r792474165
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -661,7 +661,9 @@ mapAliases ({
>    nilfs_utils = nilfs-utils; # added 2018-04-25
>    nix-direnv-flakes = nix-direnv;
>    nix-review = nixpkgs-review; # added 2019-12-22
> -  nixFlakes = nixStable; # added 2021-05-21
> +  nixFlakes = nix; # added 2021-05-21
> +  nixStable = nix; # added-2022-01-24
> +  nixUnstable = nix-unstable; # added 2022-01-24

I was under the assumption that all definitions in this file caused a warning when used. They do not. Sorry for the noise.

`nixStable` could be useful if you want to upgrade `nix` in an overlay but need to make an exception for some packages.

> `kebab-case` for package names

~The docs only specify `-`s for versions (`nix-2-5`) but it seems sensible to extrapolate this to version-like qualifiers.~

This seems to occur only 8 times, based on regex `[a-zA-Z]-[0-9]+(-[0-9]+)+ =`
