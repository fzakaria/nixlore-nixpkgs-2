From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:49:17 +0000
Message-ID: <237838.rc1270934142@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270934142
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -36,6 +43,104 @@ let
> [...]
> +          echo "No old datadir to upgrade from (expecting ${settings.old-datadir})"
> +          exit 0
> +        fi
> +
> +        if [[ -f "${settings.old-datadir}/.upgraded" ]]; then
> +          echo "Old data dir found, but was already migrated. Please remove the old path '${settings.old-datadir}' to suppress this message." >&2
> +          exit 0
> +        fi

I'm not sure if I like it that these just exit silently after the migration is done. This just causes deadcode in deployments (i.e. when the upgrade is done, the `upgradeFrom` block should be dropped from a nix expression IMHO).

However I can see that this isn't that bad because postgres shouldn't fail if it has to restart soon(tm) after an upgrade.

Opinions?
