From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gargoyle: 2019.1.1 -> 2023.1
Date: Sat, 04 Mar 2023 19:50:36 +0000
Message-ID: <218565.rc1125524542@nixpkgs.nixlore.dev>
In-Reply-To: <218565.rc1125015584@nixpkgs.nixlore.dev>
References: <218565@nixpkgs.nixlore.dev> <218565.rc1125015584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218565#discussion_r1125524542
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -1,68 +1,52 @@
> [...]
> -    mkdir -p "$out/share/applications"
> -    cp garglk/gargoyle.desktop "$out/share/applications"
> -    mkdir -p "$out/share/icons/hicolor/32x32/apps"
> -    cp garglk/gargoyle-house.png "$out/share/icons/hicolor/32x32/apps"
> +  # Fix the paths in .pc, even though it's unclear if these .pc are really useful.
> +  postFixup = ''
> +    substituteInPlace "$out"/lib/pkgconfig/garglk.pc \
> +      --replace '=''${prefix}//' '='

Thanks for having a look!

For now a fixup is needed to pass a check for `.pc` files with broken paths (https://github.com/NixOS/nixpkgs/pull/172347) (I don't entirely understand how the paths end up broken). I'll add a note that it can be removed in a future release.
