From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mysql: run postStart as an unprivileged user
Date: Thu, 13 Aug 2020 21:12:04 +0000
Message-ID: <95231.rc470251188@nixpkgs.nixlore.dev>
In-Reply-To: <95231.patch.f08049e712e6@nixpkgs.nixlore.dev>
References: <95231@nixpkgs.nixlore.dev> <95231.patch.f08049e712e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95231#discussion_r470251188
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -357,125 +365,127 @@ in
> [...]
> +          superUser = if isMariaDB then cfg.user else "root";
> +        in ''
> +          ${optionalString (!hasNotify) ''
> +            # Wait until the MySQL server is available for use
> +            count=0
> +            while [ ! -e /run/mysqld/mysqld.sock ]
> +            do
> +                if [ $count -eq 30 ]

I know, that this has been like this before, but I think 30 seconds might not be quite enough, especially for large instances. I've got two servers in production which need several minutes to start up (they're using a custom MySQL NixOS module). They're MariaDB instances however and thus have support for notify, but longer startup times (especially if eg. innodb tables need to be recovered) could happen for MySQL as well.
