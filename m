From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/sway: Add cap_sys_nice by default
Date: Mon, 26 Dec 2022 17:22:33 +0000
Message-ID: <207842.rc1057303032@nixpkgs.nixlore.dev>
In-Reply-To: <207842.patch.9896c8830321@nixpkgs.nixlore.dev>
References: <207842@nixpkgs.nixlore.dev> <207842.patch.9896c8830321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207842#discussion_r1057303032
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,13 +1,13 @@
>  { lib, stdenv, fetchFromGitHub, substituteAll, swaybg
>  , meson, ninja, pkg-config, wayland-scanner, scdoc
> -, wayland, libxkbcommon, pcre, json_c, libevdev
> +, wayland, libxkbcommon, pcre2, json_c, libevdev
>  , pango, cairo, libinput, libcap, pam, gdk-pixbuf, librsvg
> -, wlroots, wayland-protocols, libdrm
> +, wlroots_0_16, wayland-protocols, libdrm

I find it more future proof to override the callPackage call with `wlroots = wlroots_0_16` instead of hardcoding it here
