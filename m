From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 18:29:20 +0000
Message-ID: <186857.rc991549878@nixpkgs.nixlore.dev>
In-Reply-To: <186857.rc991335301@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev> <186857.rc991335301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#discussion_r991549878
X-GitHub-Login: jtojnar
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

For existing services, the NixOS module will just use systemd “drop-in” overrides, see https://www.freedesktop.org/software/systemd/man/systemd.unit.html.
