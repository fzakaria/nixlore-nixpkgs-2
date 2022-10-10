From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Mon, 10 Oct 2022 17:20:39 +0000
Message-ID: <186857.rc991506388@nixpkgs.nixlore.dev>
In-Reply-To: <186857.rc991335301@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev> <186857.rc991335301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#discussion_r991506388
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

I also think the environment variable is only used for dispatch by x-d-p.

I like the self-contained approach more. The possibility of breaking custom setups is unfortunate but reliance on a global variable is breaking custom configs as well, requiring hacks like this:

https://github.com/lilyinstarlight/foosteros/blob/78110a51c9066020cb21b662fbd48768ea5a7501/modules/nixos/programs/sway.nix#L13

I have seen several people on Matrix confused by x-d-p not receiving the variable.
