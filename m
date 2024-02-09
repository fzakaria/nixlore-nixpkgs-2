From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Fri, 09 Feb 2024 19:33:49 +0000
Message-ID: <245155.rc1484727226@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1484727226
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -654,6 +613,50 @@ in {
> [...]
> +          dbtype = mkOption {
> +            type = types.enum [ "sqlite" "pgsql" "mysql" ];
> +            default = "sqlite";
> +            description = lib.mdDoc "Database type.";
> +          };
> +          dbname = mkOption {
> +            type = types.nullOr types.str;
> +            default = "nextcloud";

<del>Don't we need the if/else here as well?</del>

Ah no, that's the filepath for sqlite.
