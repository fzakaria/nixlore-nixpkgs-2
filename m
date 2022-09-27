From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 06:14:48 +0000
Message-ID: <189724.rc980793836@nixpkgs.nixlore.dev>
In-Reply-To: <189724.patch.a5271bec01b6@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.patch.a5271bec01b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r980793836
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

Do we want this to work with games and textures too? If yes, should we `s/mods/content/`?

Also you mention generating the package set from ContentDB. This is another think I also want to do, but we should plan ahead the attrset hierarchy. Technical names in ContentDB are unique **except for forks** so we probably want to namespace content by user. I propose:

```nix
minetestContent = {
  user1 = {
    game1 = ...;
    mod1 = ...;
    texture1 = ...;
  };
  user2 = {
    game2 = ...;
    mod1 = ...; # fork
  };
  extraContent = {
    # Stuff not from ContentDB goes here.
  };
};
```
