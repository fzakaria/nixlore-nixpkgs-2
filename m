From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Wed, 19 Jul 2023 05:55:32 +0000
Message-ID: <243088.rc1267573319@nixpkgs.nixlore.dev>
In-Reply-To: <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1267573319
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -58,7 +58,14 @@
> [...]
>  }:
> -
> +let
> +  # run gsettings with desktop schemas for using in kcm_accces kcm
> +  # and in kaccess
> +  gsettings-wrapper = runCommandLocal "gsettings-wrapper" { nativeBuildInputs = [ makeWrapper ]; } ''
> +    mkdir -p $out/bin
> +    makeWrapper ${glib}/bin/gsettings $out/bin/gsettings --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas.out}/share/gsettings-schemas/${gsettings-desktop-schemas.name}

Is there a reason we can't just add that XDG_DATA_DIRS override directly into the wrapper for the calling application? It should then propagate down to everything else.
