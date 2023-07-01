From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: include XDG desktop and icon files
Date: Sat, 01 Jul 2023 18:54:24 +0000
Message-ID: <240958.rc1248929422@nixpkgs.nixlore.dev>
In-Reply-To: <240958.patch.eddeb83f1ca8@nixpkgs.nixlore.dev>
References: <240958@nixpkgs.nixlore.dev> <240958.patch.eddeb83f1ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240958#discussion_r1248929422
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix
> @@ -72,6 +87,14 @@ in stdenv.mkDerivation rec {
> [...]
>        --add-flags "-jar $out/share/shattered-pixel-dungeon.jar"
> +
> +    mkdir $out/share/applications
> +    cp ${desktopFile} $out/share/applications/shattered-pixel-dungeon.desktop
> +    for s in 16 32 48 64 128 256; do
> +      mkdir -p $out/share/icons/hicolor/''${s}x$s/apps
> +      cp desktop/src/main/assets/icons/icon_$s.png \
> +        $out/share/icons/hicolor/''${s}x$s/apps/shattered-pixel-dungeon.png

remove `mkdir`, use `install -Dm644` instead of `cp`
