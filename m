From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 00:24:03 +0000
Message-ID: <156663.rc792228894@nixpkgs.nixlore.dev>
In-Reply-To: <156663.patch.a1be7cb1c3ef@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev> <156663.patch.a1be7cb1c3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#discussion_r792228894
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

This will cause a lot of warnings that are impossible to avoid without breaking compatibility with `nixos-22.05`. I've been guilty of this and it causes pain for out-of-tree expression maintainers as users complain about warnings.
Please move these to `all-packages.nix` with a comment suggesting to move them to `aliases` in 2023.

Did you rename these because we have a convention now? I might not have followed the news on this, but if we don't have a documented convention, we probably shouldn't rename these, as the next person could change it to their preference.
