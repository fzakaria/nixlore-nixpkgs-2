From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-wayland: 7.0-rc2 -> 7.20
Date: Sat, 05 Nov 2022 06:24:16 +0000
Message-ID: <199295.rc1014589551@nixpkgs.nixlore.dev>
In-Reply-To: <199295.rc1012661400@nixpkgs.nixlore.dev>
References: <199295@nixpkgs.nixlore.dev> <199295.rc1012661400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199295#discussion_r1014589551
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -107,7 +107,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>       libX11 libXi libXcursor libXrandr libXrender libXxf86vm libXcomposite libXext
>    ])
>    ++ lib.optionals waylandSupport (with pkgs; [
> -     wayland libxkbcommon wayland-protocols wayland.dev libxkbcommon.dev
> +     wayland libxkbcommon wayland-protocols wayland.dev libxkbcommon.dev mesa.dev

BuildInputs is magic and automatically chooses the dev input I believe.

We should definitely try and decouple gbm.h from mesa to reduce rebuilds when we try to update the driver.
