From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Sat, 22 Jul 2023 06:21:06 +0000
Message-ID: <242728.rc1271255218@nixpkgs.nixlore.dev>
In-Reply-To: <242728.rc1271116538@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.rc1271116538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1271255218
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -65,28 +68,17 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> -  nativeBuildInputs = [
> -    meson ninja pkg-config scdoc wrapGAppsHook
> -  ] ++ lib.optional withMediaPlayer gobject-introspection;
> +  nativeBuildInputs = [ meson ninja pkg-config scdoc wrapGAppsHook systemd ]

It's used in [`meson.build`](https://github.com/Alexays/Waybar/blob/effad1a5c3111fa8fecf44b6129772c7cd144990/meson.build#L147) to retrieve the user units directory to put the `waybar.service` file into.
