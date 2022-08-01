From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: improve module and add test
Date: Mon, 01 Aug 2022 22:41:43 +0000
Message-ID: <183613.rc934972427@nixpkgs.nixlore.dev>
In-Reply-To: <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
References: <183613@nixpkgs.nixlore.dev> <183613.patch.a39ae5cfd5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183613#discussion_r934972427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -61,12 +60,15 @@ in
> [...]
>          };
>  
> -        options.database.createLocally = mkEnableOption "creation of database on the instance";
> -
> +        options.database.createLocally = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = "Whether to create a local database automatically.";

this needs to be rephrased. Right now it suggests we are using sqlite and don't configure the nixos postgres service.
