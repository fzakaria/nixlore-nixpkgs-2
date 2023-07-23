From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{sway,river,hyprland}: improve common wayland-session module
Date: Sun, 23 Jul 2023 22:33:49 +0000
Message-ID: <240989.rc1271569579@nixpkgs.nixlore.dev>
In-Reply-To: <240989.rc1271115623@nixpkgs.nixlore.dev>
References: <240989@nixpkgs.nixlore.dev> <240989.rc1271115623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240989#discussion_r1271569579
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

The `package` option in the Sway module was introduced in #213482 and copied as is in the River module, so see the rationale there (which I'm not sure to understand).

In the same vein, I would also be in favour of removing the `extraPackages` options in both the Sway and River modules, as they are just duplicates of `environment.systemPackages`.

I didn't look much further though, because I didn't want any breaking change in this PR.
