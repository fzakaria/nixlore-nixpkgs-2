From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 16:49:55 +0000
Message-ID: <189397.rc961858618@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961858618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>      python3
>      desktop-file-utils
>      wrapGAppsHook4
> +    gjs

This should be fixed by adding `native: true` kwarg to `find_program` here:

https://gitlab.gnome.org/GNOME/gnome-characters/-/blob/b72bf4e1a7cbe8446ef2659d432b78ac8b50df83/src/meson.build#L2

**Edit:** that might not work looking at https://mesonbuild.com/Reference-manual_functions.html#find_program but it is definitely a native build input.
