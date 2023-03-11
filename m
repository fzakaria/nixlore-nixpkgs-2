From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Sat, 11 Mar 2023 02:55:15 +0000
Message-ID: <220450.rc1133016346@nixpkgs.nixlore.dev>
In-Reply-To: <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev> <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#discussion_r1133016346
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -1,23 +1,63 @@
> -{ config, lib, pkgs, ... }:
> +{ config, pkgs, lib, ... }:
>  
>  with lib;
>  
>  let
>    cfg = config.services.xserver.windowManager.qtile;
> +  pyEnv = pkgs.python3.withPackages (p: [ cfg.package ] ++ (cfg.extraPackages p));

Do we need to worry about double-wrapping here?

If so, perhaps the default `cfg.package` should be `qtile-unwrapped`, or maybe instead this could optionally do `(cfg.package.unwrapped or cfg.package)` to get the unwrapped derivation, to allow either wrapped or unwrapped to be passed in
