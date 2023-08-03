From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Thu, 03 Aug 2023 23:28:30 +0000
Message-ID: <240989.rc1283812292@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1281764031@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1281764031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1283812292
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

However for Hyprland the portal package depends on the compositor package, so we should logically add one portal package per compositor package installed… which doesn't sound very good.
It's simpler to avoid supporting this edge case, and as you said just assume the users will use the same options everywhere, so I guess I'll revert this change.
