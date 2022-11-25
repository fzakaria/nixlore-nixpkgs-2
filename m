From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 08:56:43 +0000
Message-ID: <117126.rc1032139540@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1030170336@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1030170336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032139540
X-GitHub-Login: Izorkin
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

This is done in such a way that this code will only work when `databaseActuallyCreateLocally = false`:
```
        umask 077
...
```
And this code worked in both variants  `databaseActuallyCreateLocally`:
```
        if [ `psql ${cfg.database.name} -c \
...
```
