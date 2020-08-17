From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 12:48:03 +0000
Message-ID: <95671.rc471454424@nixpkgs.nixlore.dev>
In-Reply-To: <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471454424
X-GitHub-Login: jtojnar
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

These should probably be above `passthru`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
