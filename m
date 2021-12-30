From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Thu, 30 Dec 2021 23:47:51 +0000
Message-ID: <148344.rc776893162@nixpkgs.nixlore.dev>
In-Reply-To: <148344.rc769198008@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.rc769198008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r776893162
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -54,13 +54,14 @@ with lib;
> [...]
> +        { assertion =  cfg.extraPortals != [];
> +          message = "Setting xdg.portal.enable to true requires a portal implementation in xdg.portal.extraPortals such as xdg-desktop-portal-gtk or xdg-desktop-portal-kde.";
>          }
>        ];
>  
>        services.dbus.packages  = packages;
>        systemd.packages = packages;
> +      environment.systemPackages= packages;

Considering how much wayland relies on desktop files for stuff in general that would make sense. And without this line that file does indeed not exist.
