From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Mon, 04 Jul 2022 10:19:09 +0000
Message-ID: <118093.rc912856497@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r912856497
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -728,14 +767,34 @@ in {
>                ${optionalString (c.dbport != null) "'dbport' => '${toString c.dbport}',"}
>                ${optionalString (c.dbuser != null) "'dbuser' => '${c.dbuser}',"}
>                ${optionalString (c.dbtableprefix != null) "'dbtableprefix' => '${toString c.dbtableprefix}',"}
> -              ${optionalString (c.dbpassFile != null) "'dbpassword' => nix_read_secret('${c.dbpassFile}'),"}
> +              ${optionalString (c.dbpassFile != null) ''
> +                  dbpassword' => nix_read_file(

Shouldn't this be `nix_read_secret`?
