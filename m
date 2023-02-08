From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Wed, 08 Feb 2023 13:18:54 +0000
Message-ID: <187507.rc1100130717@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1100130717
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -4,18 +4,44 @@ with lib;
> [...]
>  let
>    cfg = config.programs.steam;
> -in {
> +  gamescopeCfg = config.programs.gamescope;
> +
> +  steam = pkgs.steam.override ({
> +    extraLibraries = pkgs: with config.hardware.opengl;
> +      if pkgs.hostPlatform.is64bit

this is the line that was updated and needs a rebase.
