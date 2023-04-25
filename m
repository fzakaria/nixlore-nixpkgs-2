From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/smokeping: fix smokeping symbolic links
Date: Tue, 25 Apr 2023 21:28:46 +0000
Message-ID: <227203.rc1177081729@nixpkgs.nixlore.dev>
In-Reply-To: <227203.rc1175327606@nixpkgs.nixlore.dev>
References: <227203@nixpkgs.nixlore.dev> <227203.rc1175327606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227203#discussion_r1177081729
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -340,9 +340,9 @@ in
>        };
>        preStart = ''
>          mkdir -m 0755 -p ${smokepingHome}/cache ${smokepingHome}/data
> -        ln -sf ${cfg.package}/htdocs/css ${smokepingHome}/css
> -        ln -sf ${cfg.package}/htdocs/js ${smokepingHome}/js
> -        ln -sf ${cgiHome} ${smokepingHome}/smokeping.fcgi
> +        rm -f ${smokepingHome}/css && ln -sf ${cfg.package}/htdocs/css ${smokepingHome}/css

I finally found the problem, the symlink pointed to file instead of directory (See the resolution problem in the below screenshot).

![2023-04-25_23-13](https://user-images.githubusercontent.com/2806307/234406349-64e4537b-89e9-419c-bb08-030571e2edae.png)
