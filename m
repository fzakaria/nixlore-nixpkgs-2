From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 04:16:12 +0000
Message-ID: <156663.rc792303067@nixpkgs.nixlore.dev>
In-Reply-To: <156663.rc792228894@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev> <156663.rc792228894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#discussion_r792303067
X-GitHub-Login: lovesegfault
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

I'm not sure I follow, why would make something an alias cause warnings? Moreover, why would the situation be better in 2023?

ISTR the convention is to use `kebab-case` for package names, but I don't remember where I got that from. I'm flexible on renaming `nixUnstable`, but IMHO `nixStable` should go; it's implied that `nix` is the stable release.
