From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-utils: fix recursive mod dependency resolution
Date: Thu, 04 Jun 2020 06:26:02 +0000
Message-ID: <89440.rc435018683@nixpkgs.nixlore.dev>
In-Reply-To: <89440.rc434881432@nixpkgs.nixlore.dev>
References: <89440@nixpkgs.nixlore.dev> <89440.rc434881432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89440#discussion_r435018683
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/utils.nix b/pkgs/games/factorio/utils.nix
> @@ -5,7 +5,7 @@ with stdenv.lib;
>  {
>    mkModDirDrv = mods: # a list of mod derivations
>      let
> -      recursiveDeps = modDrv: [modDrv] ++ optionals (modDrv.deps == []) (map recursiveDeps modDrv.deps);
> +      recursiveDeps = modDrv: [modDrv] ++ optionals (modDrv.deps != []) (map recursiveDeps modDrv.deps);

I don't see any reason why the `optionals` needs to be there. Thanks for the review!
