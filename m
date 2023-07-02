From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Sun, 02 Jul 2023 02:08:42 +0000
Message-ID: <240386.rc1249092564@nixpkgs.nixlore.dev>
In-Reply-To: <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev> <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1249092564
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  # todo: Change this out if upstream or Flatpak has a new icon file
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/mbugni/DoomRunnerFlatpak/main/DoomRunner.128.png";
> +    name = "DoomRunner.128.png";
> +    hash = "sha256-Lcsduut+yPHMt9UfFGNeNssWzxWiD6DLI37I4WxXoEM=";
> +  };

I'm concerned that LICENSE is not set in this repository.

I found this tip on [Archwiki](https://wiki.archlinux.org/title/Desktop_entries#Converting_icons). How about using ImageMagick to convert the source ico to png like this?

It seems that resizing and converting images is also done by other packages.
