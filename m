From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Thu, 20 Oct 2022 16:28:26 +0000
Message-ID: <194232.rc1000862590@nixpkgs.nixlore.dev>
In-Reply-To: <194232.patch.085e1f9e3f1c@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.patch.085e1f9e3f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1000862590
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
> +      sha256 = "sha256-XoR9EcHELbcXrTm8A3COO4VfDgqZ7krI2X2b/kr4mFw=";

> error: hash mismatch in fixed-output derivation '/nix/store/3ivg15v1q680girk11j16hgxnvzb6h31-inkscape-1.2.1-poppler-22.09.0.patch.drv':
>          specified: sha256-XoR9EcHELbcXrTm8A3COO4VfDgqZ7krI2X2b/kr4mFw=
>             got:    sha256-pArvsS/qoCTMAisF8yj3agZKrb90zRFZkck1TX0KeGc=
