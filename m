From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 06:05:03 +0000
Message-ID: <189724.rc980786451@nixpkgs.nixlore.dev>
In-Reply-To: <189724.patch.4468f6ed2756@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.patch.4468f6ed2756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r980786451
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/mods/default.nix b/pkgs/games/minetest/mods/default.nix
> @@ -0,0 +1,62 @@
> +{ pkgs ? import <nixpkgs> { } }:
> +with pkgs;
> +let buildMod = (import ./build-minetest-mod.nix { inherit stdenv; }).buildMinetestMod;
> +in
> +{
> +
> +  creaturaMod = buildMod {

I think the `Mod` suffix is redundant since we are already in the minetestMods scope, and names in contentdb are unique across mods and games (not forks though)
