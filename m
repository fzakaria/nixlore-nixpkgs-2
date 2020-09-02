From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Wed, 02 Sep 2020 06:13:39 +0000
Message-ID: <96697.rc481768419@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r481768419
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -117,7 +125,9 @@ in {
>        }
>      ];
>      environment = {
> -      systemPackages = [ swayPackage ] ++ cfg.extraPackages;
> +      systemPackages = [ swayPackage ]
> +        ++ (if cfg.useXwayland then [config.services.xwayland.package] else [])

Isn't the xwayland module already installing the package?
