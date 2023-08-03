From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Thu, 03 Aug 2023 23:14:51 +0000
Message-ID: <240989.rc1283804937@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1281764031@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1281764031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1283804937
X-GitHub-Login: m-bdf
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

Good catch.

I made the package option nullable here to match the Sway and River modules.
The goal was to allow enabling both the nixpkgs module to set system-wide options, and the HM module to install the compositor itself, "so different users can have different versions / package overrides" (from [this comment](https://github.com/NixOS/nixpkgs/pull/213482#issuecomment-1647907857)).
