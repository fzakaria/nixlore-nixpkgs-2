From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Thu, 14 Jan 2021 18:42:02 +0000
Message-ID: <109235.rc557610856@nixpkgs.nixlore.dev>
In-Reply-To: <109235.rc557609183@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.rc557609183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r557610856
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -52,6 +54,7 @@ stdenv.mkDerivation rec {
>      fluidsynth wayland wayland-protocols
>    ] ++ optional (!stdenv.hostPlatform.isAarch64) live555
>      ++ optionals withQt5    [ qtbase qtsvg qtx11extras ]
> +    ++ optionals skins2Support (with xorg; [ libXpm freetype libXext libXinerama ])

Is `xorg` deprecated? I asked @lucasew to use `xorg` because it is already used in https://github.com/NixOS/nixpkgs/pull/109235/files#diff-e0d4a136479523bc5cfaf6a3bf53dcdb52dd51911f7fbaf199a0136e8e49371fR52.

If the idea is to not used `xorg`, I would prefer to not use it on https://github.com/NixOS/nixpkgs/pull/109235/files#diff-e0d4a136479523bc5cfaf6a3bf53dcdb52dd51911f7fbaf199a0136e8e49371fR52.
