From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/smokeping: fix smokeping symbolic links
Date: Mon, 24 Apr 2023 13:59:16 +0000
Message-ID: <227203.rc1175329390@nixpkgs.nixlore.dev>
In-Reply-To: <227203.rc1175327606@nixpkgs.nixlore.dev>
References: <227203@nixpkgs.nixlore.dev> <227203.rc1175327606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227203#discussion_r1175329390
X-GitHub-Login: RaitoBezarius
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

Ideally, `ln -sf` should be able to recreate the symlinks, the origin of the read-only filesystem seems to be somewhere else and I'm not sure why `rm` works.
Maybe it's a permission at creation time issue?
