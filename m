From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.mutter: Fix stride calculation when using dmabufs
Date: Sun, 14 Aug 2022 10:09:07 +0000
Message-ID: <186435.rc945263263@nixpkgs.nixlore.dev>
In-Reply-To: <186435.patch.fef487f95cf9@nixpkgs.nixlore.dev>
References: <186435@nixpkgs.nixlore.dev> <186435.patch.fef487f95cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186435#discussion_r945263263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
> @@ -64,6 +64,10 @@ let self = stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit zenity;
>      })
> +
> +    # Fix stride calculation, see https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2513
> +    # The patch was merged into the main mutter repository and should be included from GNOME 43.0.

Why are we not fetchpatch'ing it?
