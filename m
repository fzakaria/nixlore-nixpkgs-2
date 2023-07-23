From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Sun, 23 Jul 2023 20:36:32 +0000
Message-ID: <240989.rc1271555005@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1271114038@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1271114038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271555005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
> @@ -1,23 +1,27 @@
> [...]
> +
> +  xdg.portal = {
> +    enable = mkDefault true;
> +
> +    # For screen sharing
> +    extraPortals = if isHyprland
> +      then [ pkgs.xdg-desktop-portal-hyprland ]
> +      else [ pkgs.xdg-desktop-portal-wlr ];

I mean the condition itself should be removed as it isn't really generic
