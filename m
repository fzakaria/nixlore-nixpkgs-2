From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:14:10 +0000
Message-ID: <141650.rc743697451@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc739113465@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc739113465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743697451
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +          if [ ! -d '${cfg.contentDir}' ]; then
> +            mkdir -p '${cfg.contentDir}'
> +            chown -R agate:agate '${cfg.contentDir}'
> +          fi
> +          if [ ! -d '${cfg.certificatesDir}' ]; then
> +            mkdir -p '${cfg.certificatesDir}'
> +            chown -R agate:agate '${cfg.certificatesDir}'
> +          fi

Replaced with `StateDirectory`
