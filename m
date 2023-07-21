From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Fri, 21 Jul 2023 21:14:14 +0000
Message-ID: <240989.rc1271115623@nixpkgs.nixlore.dev>
In-Reply-To: <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.patch.95674de399b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271115623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -1,26 +1,29 @@
> [...]
> -in {
> +in
> +{
>    options.programs.river = {
>      enable = mkEnableOption (lib.mdDoc "river, a dynamic tiling Wayland compositor");
>  
>      package = mkOption {
>        type = with types; nullOr package;

Why is this option nullOr? If we gate things behind the enable option we can remove this.
