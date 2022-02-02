From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 02 Feb 2022 19:02:35 +0000
Message-ID: <157862.rc797931318@nixpkgs.nixlore.dev>
In-Reply-To: <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r797931318
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -130,24 +137,31 @@ in mkDerivation rec {
> [...]
> +  #'';
>  
>    meta = {
>      description = "A Free and Open Source Geographic Information System";
>      homepage = "https://www.qgis.org";
>      license = lib.licenses.gpl2Plus;
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; linux ++ darwin;

I'd make this a lteral: `[ liunx darwin ]`.
