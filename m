From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Tue, 12 Jan 2021 23:37:02 +0000
Message-ID: <109235.rc556167560@nixpkgs.nixlore.dev>
In-Reply-To: <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r556167560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -52,6 +53,7 @@ stdenv.mkDerivation rec {
>      fluidsynth wayland wayland-protocols
>    ] ++ optional (!stdenv.hostPlatform.isAarch64) live555
>      ++ optionals withQt5    [ qtbase qtsvg qtx11extras ]
> +    ++ optionals skins2Support (with pkgs; [ xorg.libXpm freetype xorg.libXext xorg.libXinerama ])

```suggestion
    ++ optionals skins2Support [ libXpm freetype libXext libXinerama ])
```

Something like that. Please test this.
