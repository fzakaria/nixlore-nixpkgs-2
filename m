From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 26 Oct 2021 09:25:01 +0000
Message-ID: <117126.rc736333011@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r736333011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -472,8 +472,19 @@ in {
> [...]
> +
> +        export PGPASSFILE
> +        PGPASSFILE=/tmp/pgpasswd$$
> +        cat > $PGPASSFILE <<EOF
> +        ${cfg.database.host}:${toString cfg.database.port}:${cfg.database.name}:${cfg.database.user}:$(cat ${cfg.database.passwordFile})
> +        EOF
> +
> +        if [ `psql --host ${cfg.database.host} --user ${cfg.database.user} ${cfg.database.name} -c \

Please use $()
