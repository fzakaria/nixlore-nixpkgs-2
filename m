From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-wayland: 7.0-rc2 -> 7.20
Date: Fri, 04 Nov 2022 14:53:09 +0000
Message-ID: <199295.rc1014122871@nixpkgs.nixlore.dev>
In-Reply-To: <199295.rc1012661400@nixpkgs.nixlore.dev>
References: <199295@nixpkgs.nixlore.dev> <199295.rc1012661400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199295#discussion_r1014122871
X-GitHub-Login: SuperSamus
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

Maybe you should put a comment on it.
Also, a bit OT, searching though nixpkgs there are other packages that use `mesa` just for `gbm` (I found at least 15 of them thanks to comments), however they simply use `mesa` in `buildInputs` instead of `mesa.dev`. Should that be changed?
