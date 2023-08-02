From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Wed, 02 Aug 2023 11:18:08 +0000
Message-ID: <240989.rc1281764031@nixpkgs.nixlore.dev>
In-Reply-To: <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1281764031
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -25,18 +24,26 @@ in
>        '';
>      };
>  
> -    package = mkPackageOptionMD pkgs "hyprland" { };
> +    package = mkPackageOptionMD pkgs "hyprland" {
> +      nullable = true;

The package must never be null. It is needed by `hyprland-share-picker`, which is a component of the `xdg-desktop-portal-hyprland`, used to pick outputs/windows/regions to share. The versions have to match so that no errors happen (we've had a few instances of broken screenshare before).

In most cases, this package will match the HM module package, as long as the users use the same options for them.
