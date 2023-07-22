From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Sat, 22 Jul 2023 06:03:52 +0000
Message-ID: <240989.rc1271253825@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1271115623@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1271115623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271253825
X-GitHub-Login: m-bdf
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

This comes from the Sway module, which this module is based on. The description says we should set it to null if we use the HM module (nix-community/home-manager#3977) to install River.
