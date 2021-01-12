From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/portal: fix loading portals from systemd service
Date: Tue, 12 Jan 2021 00:06:50 +0000
Message-ID: <109060.rc555417916@nixpkgs.nixlore.dev>
In-Reply-To: <109060.patch.a13064ae2733@nixpkgs.nixlore.dev>
References: <109060@nixpkgs.nixlore.dev> <109060.patch.a13064ae2733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109060#discussion_r555417916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -62,9 +62,12 @@ with lib;
> [...]
>  
> +      systemd.user.services.xdg-desktop-portal.environment = {
> +        XDG_DESKTOP_PORTAL_DIR = "${joinedPortals}/share/xdg-desktop-portal/portals";
> +      };
> +
>        environment.variables = {
>          GTK_USE_PORTAL = mkIf cfg.gtkUsePortal "1";
> -        XDG_DESKTOP_PORTAL_DIR = "${joinedPortals}/share/xdg-desktop-portal/portals";

this should work for the systemd user service if you just change it to `environment.sessionVariables`.
