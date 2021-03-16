From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 21:07:26 +0000
Message-ID: <116544.rc595540926@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595540926
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -23,9 +23,13 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libGL wayland wayland-protocols libinput libxkbcommon pixman
>      xcbutilwm libX11 libcap xcbutilimage xcbutilerrors mesa
> -    libpng ffmpeg
> +    libpng ffmpeg libuuid xorg.xcbutilrenderutil xwayland

put `xcbutilrenderutil` explicitly as dependency (and use `inherit (xorg) xcbutilrenderutil;` in the callPackage).
