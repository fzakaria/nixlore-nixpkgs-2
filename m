From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: use ln with -f
Date: Wed, 12 Apr 2023 20:47:35 +0000
Message-ID: <224996.rc1164638510@nixpkgs.nixlore.dev>
In-Reply-To: <224996.rc1160227985@nixpkgs.nixlore.dev>
References: <224996@nixpkgs.nixlore.dev> <224996.rc1160227985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224996#discussion_r1164638510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -339,14 +339,10 @@ in
> [...]
> -        ln -s ${cfg.package}/htdocs/cropper ${smokepingHome}/cropper
> -        rm -f ${smokepingHome}/css
> -        ln -s ${cfg.package}/htdocs/css ${smokepingHome}/css
> -        rm -f ${smokepingHome}/js
> -        ln -s ${cfg.package}/htdocs/js ${smokepingHome}/js
> -        rm -f ${smokepingHome}/smokeping.fcgi
> -        ln -s ${cgiHome} ${smokepingHome}/smokeping.fcgi
> +        ln -sf ${cfg.package}/htdocs/cropper ${smokepingHome}/cropper

Yeah, that path does not exist. Dropped it.
