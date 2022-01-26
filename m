From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 12:17:27 +0000
Message-ID: <156663.rc792579556@nixpkgs.nixlore.dev>
In-Reply-To: <156663.rc792228894@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev> <156663.rc792228894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#discussion_r792579556
X-GitHub-Login: SuperSandro2000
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

This rename is totally unnecessary and we haven't even agreed upon how to name it. It will also break things where alias are disabled like my local setup or nixpkgs-review. If the rename is kept in all-packages.nix until next stable release there is some time to adjust to it. Also please move that to another PR since it is a bigger topic and we could then move on (or not) with the extraction.
