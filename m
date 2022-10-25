From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 10:50:06 +0000
Message-ID: <197613.rc1004323759@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003818519@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003818519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004323759
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +        rm -f ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/initdb
> +        rm -f ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/pg_ctl
> +        rm -f ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/postgres
> +        rm -f ${cfg.homeDir}/.config/coderv2/postgres/bin/share
> +        ln -s ${pkgs.postgresql_14}/bin/initdb ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/initdb
> +        ln -s ${pgCtl} ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/pg_ctl
> +        ln -s ${pkgs.postgresql_14}/bin/postgres ${cfg.homeDir}/.config/coderv2/postgres/bin/bin/postgres
> +        ln -s ${pkgs.postgresql_14}/share ${cfg.homeDir}/.config/coderv2/postgres/bin/

I will remove the internal postgres support
