From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Wed, 02 Aug 2023 11:19:57 +0000
Message-ID: <240989.rc1281765823@nixpkgs.nixlore.dev>
In-Reply-To: <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1281765823
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -57,24 +64,23 @@ in
> [...]
> -      xwayland.enable = mkDefault cfg.xwayland.enable;
> -    };
> -
> -    security.polkit.enable = true;
> -
> -    services.xserver.displayManager.sessionPackages = [ cfg.finalPackage ];
> +      # For screen sharing
> +      xdg.portal = {

Shouldn't xdg portals be enabled inside `wayland-session.nix`? They are an important part of the Wayland desktop experience and should be enabled by default.
