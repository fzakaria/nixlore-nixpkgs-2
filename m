From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Thu, 20 Jan 2022 06:03:36 +0000
Message-ID: <148344.rc788373608@nixpkgs.nixlore.dev>
In-Reply-To: <148344.rc780834785@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev> <148344.rc780834785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#discussion_r788373608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -48,23 +48,29 @@ with lib;
> [...]
>  
>        environment.sessionVariables = {
>          GTK_USE_PORTAL = mkIf cfg.gtkUsePortal "1";
>          XDG_DESKTOP_PORTAL_DIR = "${joinedPortals}/share/xdg-desktop-portal/portals";
> +        # fixes screen sharing on plasmawayland on non-chromium apps by linking
> +        # share/applications/*.desktop files
> +        # see https://github.com/NixOS/nixpkgs/issues/145174
> +        XDG_DATA_DIRS = [ "${joinedPortals}/share" ];

I meant same in the way that it pulls in other files than just `share/applications`
