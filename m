From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:35:20 +0000
Message-ID: <237838.rc1270974297@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1270934142@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1270934142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270974297
X-GitHub-Login: RaitoBezarius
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

In the old days, you would have an email "PostgreSQL has completed migration successfully"
