From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Sat, 22 Jul 2023 06:10:01 +0000
Message-ID: <240989.rc1271254323@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1271114038@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1271114038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271254323
X-GitHub-Login: m-bdf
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

Do you mean setting `xdg.portal.extraPortals` in the individual modules (Sway, River, Hyprland) instead of the common `wayland-session` one?
