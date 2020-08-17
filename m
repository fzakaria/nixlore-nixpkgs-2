From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 14:46:16 +0000
Message-ID: <95671.rc471529793@nixpkgs.nixlore.dev>
In-Reply-To: <95671.rc471454424@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.rc471454424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471529793
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/aisleriot/default.nix b/pkgs/desktops/gnome-3/games/aisleriot/default.nix
> @@ -26,6 +34,17 @@ stdenv.mkDerivation rec {
> [...]
> +    patchShebangs data/meson_desktopfile.py
> +    patchShebangs data/icons/meson_updateiconcache.py
> +    patchShebangs src/lib/meson_compileschemas.py
> +  '';
> +
> +  mesonFlags = [
> +    "-Dtheme_kde=false"
> +  ];

Thanks for point that out, I have been looking for a standard for a while
