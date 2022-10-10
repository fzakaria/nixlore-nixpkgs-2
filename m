From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 18:00:41 +0000
Message-ID: <186857.rc991532153@nixpkgs.nixlore.dev>
In-Reply-To: <186857.rc991335301@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev> <186857.rc991335301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#discussion_r991532153
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -91,11 +91,11 @@ in
> [...]
>          systemPackages = [ joinedPortals ];
> -        pathsToLink = [ "/share/applications" ];
> +        inherit (joinedPortals) pathsToLink;
>  
>          sessionVariables = {
>            GTK_USE_PORTAL = mkIf cfg.gtkUsePortal "1";
> -          XDG_DESKTOP_PORTAL_DIR = "${joinedPortals}/share/xdg-desktop-portal/portals";
> +          XDG_DESKTOP_PORTAL_DIR = "/run/current-system/sw/share/xdg-desktop-portal/portals";

If users truly need the variable, they can actually set it themselves because xdp are now in the global share. I'll try to get it into the user service but I don't know how well that will turn out since we don't actually generate it ourselves.
