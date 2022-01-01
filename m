From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Sat, 01 Jan 2022 18:30:25 +0000
Message-ID: <148344.rc777128551@nixpkgs.nixlore.dev>
In-Reply-To: <148344.rc769198008@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.rc769198008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r777128551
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

You mean like this?

```nix
environment.systemPackages = [(pkgs.runCommand "xdg-desktop-portal-desktops" {} ''
  mkdir -p "$out/share/applications/"
  cp "${pkgs.xdg-desktop-portal-gtk}/share/applications"/* "$out/share/applications/"
  cp "${pkgs.xdg-desktop-portal-kde}/share/applications"/* "$out/share/applications/"
'')];
```

That way it does, in fact, work. The desktop file contains the full path to the portal executable:
```
Exec=/nix/store/i6rxcrs3bzy91hvjrs76g7d5jdqlg2f3-xdg-desktop-portal-kde-5.23.4/libexec/xdg-desktop-portal-kde
```
FWIW, this location is NOT in `PATH`.
