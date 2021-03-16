From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 21:02:06 +0000
Message-ID: <116544.rc595537813@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595537813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -23,9 +23,13 @@ stdenv.mkDerivation rec {
> [...]
>      libGL wayland wayland-protocols libinput libxkbcommon pixman
>      xcbutilwm libX11 libcap xcbutilimage xcbutilerrors mesa
> -    libpng ffmpeg
> +    libpng ffmpeg libuuid xorg.xcbutilrenderutil xwayland
>    ];
>  
> +  prePatch = ''
> +    sed -i 's/0.12.0/0.13.0/' meson.build

Use `substituteInPlace` here.

(To be honest I also prefer sed, but using the nixpkgs-provided functions is the preferrable way.)
