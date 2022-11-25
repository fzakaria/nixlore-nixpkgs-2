From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 09:05:19 +0000
Message-ID: <117126.rc1032147181@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1030170336@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1030170336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032147181
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -511,7 +538,16 @@ in {
> [...]
> +
> +        export PGPASSFILE
> +        PGPASSFILE=$(mktemp)
> +        cat > $PGPASSFILE <<EOF
> +        ${cfg.database.host}:${toString cfg.database.port}:${cfg.database.name}:${cfg.database.user}:$(cat ${cfg.database.passwordFile})
> +        EOF
> +
> +      '' + ''

Ah yes thanks! My bad.
