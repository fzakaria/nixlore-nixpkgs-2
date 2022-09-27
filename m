From: "hllizi" <hllizi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 07:13:20 +0000
Message-ID: <189724.rc980846593@nixpkgs.nixlore.dev>
In-Reply-To: <189724.rc980786783@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.rc980786783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r980846593
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
> @@ -0,0 +1,31 @@
> [...]
> +        name = "minetest-with-mods";
> +        buildInputs = [ pkgs.makeWrapper ];
> +        paths = [
> +          minetest
> +        ] ++ mods;
> +        postBuild = ''
> +          wrapProgram $out/bin/minetest \
> +            --set MINETEST_MOD_PATH ${modPaths}

I guess not, not with this variable. Not to my knowledge at least.
