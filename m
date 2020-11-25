From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos auto-upgrade: remove flag when flake
Date: Wed, 25 Nov 2020 07:23:56 +0000
Message-ID: <104870.rc530154531@nixpkgs.nixlore.dev>
In-Reply-To: <104870.patch.5790bb073f8c@nixpkgs.nixlore.dev>
References: <104870@nixpkgs.nixlore.dev> <104870.patch.5790bb073f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104870#discussion_r530154531
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -109,7 +109,7 @@ in {
>        '';
>      }];
>  
> -    system.autoUpgrade.flags = [ "--no-build-output" ]
> +    system.autoUpgrade.flags = optionals (cfg.flake == null) [ "--no-build-output" ]
>        ++ (if cfg.flake == null then
>          (if cfg.channel == null then

Wouldn't it be nicer to put the flag in here instead?

`[ "--no-build-output" ] ++ (if cfg.channel == null then`
