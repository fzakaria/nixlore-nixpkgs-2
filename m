From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:51:17 +0000
Message-ID: <237838.rc1270935588@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270935588
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +43,104 @@ let
> [...]
> +          freeformType = types.attrsOf (types.oneOf [
> +            types.bool
> +            types.str
> +            types.path
> +            (types.listOf lib.types.str)
> +          ]) // {
> +            description = lib.mdDoc
> +              "Type of flags accepted by pg_upgrade (see [pg_upgrade](https://www.postgresql.org/docs/current/pgupgrade.html))";

Have you checked how this looks like in the rendered manual? I'm not sure if it looks the way you inteded. Generally, I think that it's probably better to move this to the option's description.
