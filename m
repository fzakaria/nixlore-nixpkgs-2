From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Sun, 23 Jul 2023 11:26:02 +0000
Message-ID: <243088.rc1271429435@nixpkgs.nixlore.dev>
In-Reply-To: <243088.rc1267573319@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.rc1267573319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1271429435
X-GitHub-Login: Alper-Celik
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

@K900 if you think using XDG_DATA_DIRS more appropriate i can change it
