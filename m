From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Wed, 15 Dec 2021 02:42:28 +0000
Message-ID: <148344.rc769199819@nixpkgs.nixlore.dev>
In-Reply-To: <148344.rc769198008@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.rc769198008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r769199819
X-GitHub-Login: jtojnar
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

Hmm, there appears to be a [dummy desktop file](https://github.com/flatpak/xdg-desktop-portal-gtk/commit/3fd9e6715a98a71c09eea0f6eb00888a7ecd1970) that would warrant this. Could you please add a comment about that?

But I do not see how would this fix anything other than the issue described in the commit message introducing the desktop file.
