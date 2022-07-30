From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Sat, 30 Jul 2022 14:11:20 +0000
Message-ID: <183613.rc933810995@nixpkgs.nixlore.dev>
In-Reply-To: <183613.rc933049418@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.rc933049418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r933810995
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -61,12 +56,15 @@ in
> [...]
>  
> -        options.database.createLocally = mkEnableOption "creation of database on the instance";
> -
> +        options.database.createLocalDatabase = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = "Whether to create a local database automatically.";
> +        };

You have a point.
