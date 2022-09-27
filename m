From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 11:52:34 +0000
Message-ID: <189724.rc981140911@nixpkgs.nixlore.dev>
In-Reply-To: <189724.rc980785604@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.rc980785604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r981140911
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
> @@ -0,0 +1,33 @@
> [...]
> +      path ? ".",
> +      addonInfo ? null,
> +      ...
> +    }:
> +    stdenv.mkDerivation (attrs // {
> +        name = namePrefix + name;
> +        nativeBuildInputs = [];
> +        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;

I think `*Phase` inherits are needed if we want to skip the default ones (and still allow pre/post, so no `dont*`)
