From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mysql: run postStart as an unprivileged user
Date: Fri, 14 Aug 2020 01:27:48 +0000
Message-ID: <95231.rc470361900@nixpkgs.nixlore.dev>
In-Reply-To: <95231.rc470251188@nixpkgs.nixlore.dev>
References: <95231@nixpkgs.nixlore.dev> <95231.rc470251188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95231#discussion_r470361900
X-GitHub-Login: aanderse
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

@aszlig if you want to provide a value for me I'd be happy to add a commit for you in my next PR against this module (which is coming soon). I've seen 600 seconds as a timeout on some other distros for `mysql`.
