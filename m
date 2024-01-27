From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 27 Jan 2024 10:45:36 +0000
Message-ID: <245155.rc1468440583@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1468440583
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -653,6 +613,41 @@ in {
> [...]
> +              instead if `services.nextcloud.database.createLocally` is true and
> +              `services.nextcloud.extraOptions.dbtype` is either `pgsql` or
> +              `mysql`.
> +            '';
> +          };
> +          dbtableprefix = mkOption {
> +            type = types.nullOr types.str;
> +            default = "oc_";

I think it's wrong to allow null here and then set the upstream default anyways: I think we should either adhere to upstream defaults wherever possible or use `null`. I'd prefer the former.
