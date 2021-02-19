From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitlab: Clean config dir, switch to puma, split PreStart script and more
Date: Fri, 19 Feb 2021 13:53:11 +0000
Message-ID: <113635.rc579200537@nixpkgs.nixlore.dev>
In-Reply-To: <113635.rc579102291@nixpkgs.nixlore.dev>
References: <113635@nixpkgs.nixlore.dev> <113635.rc579102291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113635#discussion_r579200537
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -655,36 +655,43 @@ in {
> [...]
> +        pkgs.util-linux
> +      ];
>        script = ''
>          set -eu
>  
> -        PSQL="${pkgs.util-linux}/bin/runuser -u ${pgsql.superUser} -- psql --port=${toString pgsql.port}"
> +        PSQL() {
> +            runuser -u ${pgsql.superUser} -- psql --port=${toString pgsql.port} "$@"

Good point! It's fixed now.
