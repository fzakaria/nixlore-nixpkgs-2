From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Tue, 25 May 2021 21:37:28 +0000
Message-ID: <124427.rc639223187@nixpkgs.nixlore.dev>
In-Reply-To: <124427.rc639210509@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.rc639210509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r639223187
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,53 +1,65 @@
> [...]
> -    icon = icon;
> -    comment = "Open source Old School RuneScape client";
> -    terminal = "false";
> -    desktopName = "RuneLite";
> -    genericName = "Oldschool Runescape";
> -    categories = "Game";
> -    startupNotify = null;
> +  # The `.so` files provided by these two jars aren't detected by RuneLite for some reason, so we have to provide them manually

The JARs are not distributed with runelite itself, they are downloaded on first startup. But when activating the GPU plugin, runelite looks for the contained `.so`s in  `$PWD/natives` for some reason. This is a workaround: download the JARs and extract the `.so`s into the `$out/natives`, then `cd` to `$out` when running runelite.
