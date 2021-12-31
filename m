From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Fri, 31 Dec 2021 12:13:05 +0000
Message-ID: <148344.rc776993791@nixpkgs.nixlore.dev>
In-Reply-To: <148344.rc769198008@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.rc769198008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r776993791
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

I do not think the desktop file does anything other than the mentioned window to icon association. If the desktop file was responsible, installing the following should also fix it:

```nix
(pkgs.runCommand "xdg-desktop-portal-desktops" {} ''
  mkdir -p "$out/share/applications/"
  cp "${pkgs.xdg-desktop-portal-gtk}/share/applications"/* "$out/share/applications/"
  cp "${pkgs.xdg-desktop-portal-kde}/share/applications"/* "$out/share/applications/"
'')
```
