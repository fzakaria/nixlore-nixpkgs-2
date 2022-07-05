From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 05 Jul 2022 22:11:38 +0000
Message-ID: <118093.rc914246156@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc912856497@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc912856497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r914246156
X-GitHub-Login: stuebinm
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

it should be, yes! seems to have been forgotten at some point in this PR's history …
