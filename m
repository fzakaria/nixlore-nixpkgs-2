From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Fri, 28 Oct 2022 11:07:11 +0000
Message-ID: <194232.rc1007942935@nixpkgs.nixlore.dev>
In-Reply-To: <194232.rc1007672346@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.rc1007672346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1007942935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -78,6 +79,12 @@ stdenv.mkDerivation rec {
>        # e.g., those from the "Effects" menu.
>        python3 = "${python3Env}/bin/python";
>      })
> +    # Use the patch from the Arch Linux package repository to support
> +    # Poppler 22.09.0.
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/b2f65dfb60ae0c8cd6cd9affd3d71064082a6201/trunk/inkscape-1.2.1-poppler-22.09.0.patch";
> +      sha256 = "sha256-pArvsS/qoCTMAisF8yj3agZKrb90zRFZkck1TX0KeGc=";

`https://github.com/archlinux/svntogit-packages/raw/b2f65dfb60ae0c8cd6cd9affd3d71064082a6201/trunk/inkscape-1.2.1-poppler-22.09.0.patch` makes it easier to go back to the git repo.
