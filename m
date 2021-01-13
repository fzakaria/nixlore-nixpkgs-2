From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Wed, 13 Jan 2021 16:44:18 +0000
Message-ID: <109235.rc556671360@nixpkgs.nixlore.dev>
In-Reply-To: <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r556671360
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -52,6 +54,7 @@ stdenv.mkDerivation rec {
>      fluidsynth wayland wayland-protocols
>    ] ++ optional (!stdenv.hostPlatform.isAarch64) live555
>      ++ optionals withQt5    [ qtbase qtsvg qtx11extras ]
> +    ++ optionals skins2Support [ libXpm freetype libXext libXinerama ]

```suggestion
    ++ optionals skins2Support with xorg; [ libXpm freetype libXext libXinerama ]
```

This way, you don't need to add `libXpm`, `libXext` and `libXinerama` as parameters (only `freetype`).
