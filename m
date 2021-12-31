From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Fri, 31 Dec 2021 12:05:55 +0000
Message-ID: <148344.rc776992559@nixpkgs.nixlore.dev>
In-Reply-To: <148344.patch.e9c491052479@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.patch.e9c491052479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r776992559
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -54,13 +54,18 @@ with lib;
> [...]
> +          message = "Setting xdg.portal.enable to true requires a portal implementation in xdg.portal.extraPortals such as xdg-desktop-portal-gtk or xdg-desktop-portal-kde.";
>          }
>        ];
>  
>        services.dbus.packages  = packages;
>        systemd.packages = packages;
> +      # fixes screen sharing on non-chromium apps by linking
> +      # share/applications/org.freedesktop.impl.portal.desktop.*.desktop files

Only KDE portal uses this naming scheme. All other portal implementations either use unqualified one (`xdg-desktop-portal-gtk`, `xdg-desktop-portal-gnome`) or do not ship desktop file at all (`pantheon.xdg-desktop-portal-pantheon`, `xdg-desktop-portal-wlr`).
