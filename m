From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-utils: fix recursive mod dependency resolution
Date: Wed, 03 Jun 2020 21:58:54 +0000
Message-ID: <89440.rc434881432@nixpkgs.nixlore.dev>
In-Reply-To: <89440.patch.9eb7b9af36bc@nixpkgs.nixlore.dev>
References: <89440@nixpkgs.nixlore.dev> <89440.patch.9eb7b9af36bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89440#discussion_r434881432
X-GitHub-Login: NickHu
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

Why is this written like this? `map` over an empty list should be empty so there ought to be no reason not to write it as:

```nix
recursiveDeps = modDrv: [modDrv] ++ map recursiveDeps modDrv.deps
```

Am I missing something here?
