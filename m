From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/smokeping: fix smokeping symbolic links
Date: Mon, 24 Apr 2023 15:36:13 +0000
Message-ID: <227203.rc1175468800@nixpkgs.nixlore.dev>
In-Reply-To: <227203.rc1175327606@nixpkgs.nixlore.dev>
References: <227203@nixpkgs.nixlore.dev> <227203.rc1175327606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227203#discussion_r1175468800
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

I was sure this pull request was going to query :)

For my part, I do not see any permission problem (see the screenshot)
![2023-04-24_17-33](https://user-images.githubusercontent.com/2806307/234045429-9bdf255e-2521-4407-8edc-a7c8c56ee608.png)
