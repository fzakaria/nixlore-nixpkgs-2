From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Fri, 01 Oct 2021 11:35:37 +0000
Message-ID: <139604.rc720171682@nixpkgs.nixlore.dev>
In-Reply-To: <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720171682
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -441,11 +551,33 @@ in {
> [...]
> +              'autocreate' => ${toString args.autocreate},
> +              'key' => '${args.key}',
> +              'secret' => nix_read_secret('${args.secretFile}'),
> +              ${optionalString (args.hostname != null) "'hostname' => '${args.hostname}',"}
> +              ${optionalString (args.port != null) "'port' => ${toString args.port},"}
> +              ${optionalString (args.useSsl != null) "'use_ssl' => ${if args.useSsl then "true" else "false"},"}
> +              ${optionalString (args.region != null) "'region' => '${args.region}',"}
> +              'use_path_style' => ${if args.usePathStyle then "true" else "false"},

You can use `lib.boolToString` here.
