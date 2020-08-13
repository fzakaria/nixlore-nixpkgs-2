From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mysql: run postStart as an unprivileged user
Date: Thu, 13 Aug 2020 21:03:54 +0000
Message-ID: <95231.rc470247147@nixpkgs.nixlore.dev>
In-Reply-To: <95231.rc470093035@nixpkgs.nixlore.dev>
References: <95231@nixpkgs.nixlore.dev> <95231.rc470093035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95231#discussion_r470247147
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -357,125 +365,127 @@ in
> [...]
> +                count=$((count++))
> +                sleep 1
> +            done
> +          ''}
> +
> +          if [ -f ${cfg.dataDir}/mysql_init ]
> +          then
> +              # While MariaDB comes with a 'mysql' super user account since 10.4.x MySQL does not

Thanks for the review and suggestion.
