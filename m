From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Sat, 30 Jul 2022 13:05:05 +0000
Message-ID: <183613.rc933803427@nixpkgs.nixlore.dev>
In-Reply-To: <183613.rc933049418@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.rc933049418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r933803427
X-GitHub-Login: aanderse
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

Why are you renaming this? The database word is redundant and many other NixOS modules use `database.createLocally`. Consistency and well established patterns are good.
