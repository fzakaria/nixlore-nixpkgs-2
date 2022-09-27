From: "hllizi" <hllizi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 07:20:44 +0000
Message-ID: <189724.rc980853386@nixpkgs.nixlore.dev>
In-Reply-To: <189724.rc980793836@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.rc980793836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r980853386
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31876,6 +31876,15 @@ with pkgs;
> [...]
> +  minetest-mods = callPackage ../games/minetest/mods { };
> +
> +  minetestWithMods = import ../games/minetest/minetest-with-mods.nix
> +                                pkgs
> +                                {
> +                                    inherit minetest-mods;
> +                                    inherit minetest;
> +                                  };

Having this for all content would definitely be nice, but I'm not sure whether it would be good to integrate that into this PR. It should be no problem to deal with that separately and then just override the `minetest` argument to combine the two package modifications.

Regarding your solution to the name space problem, I think thats how we should do it.
