From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Sat, 19 Dec 2020 17:25:00 +0000
Message-ID: <90282.rc546262007@nixpkgs.nixlore.dev>
In-Reply-To: <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r546262007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -141,18 +163,15 @@ in rec {
> [...]
>    '' + lib.optionalString withSDL ''
>      ln -s ${xonotic-unwrapped}/bin/xonotic-sdl $out/bin/xonotic-sdl
> -    ln -sf $out/bin/xonotic-sdl $out/bin/xonotic
>    '' + lib.optionalString (withSDL || withGLX) ''
>      mkdir -p $out/share
>      ln -s ${xonotic-unwrapped}/share/icons $out/share/icons
>      ${desktopItem.buildCommand}
> -  '' + ''

I'm pretty sure the server needs the data as well.
