From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 11:53:57 +0000
Message-ID: <189724.rc981142140@nixpkgs.nixlore.dev>
In-Reply-To: <189724.rc980793836@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.rc980793836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r981142140
X-GitHub-Login: fgaz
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

Makes sense, but looking forward to that I'd still call the top-level attribute minetestContent or minetest-content
