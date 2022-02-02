From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 02 Feb 2022 19:09:07 +0000
Message-ID: <157862.rc797935781@nixpkgs.nixlore.dev>
In-Reply-To: <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r797935781
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -131,18 +138,24 @@ in mkDerivation rec {
> [...]
>      # grass has to be availble on the command line even though we baked in
>      # the path at build time using GRASS_PREFIX
> +  '' + lib.optionalString stdenv.isLinux ''
>      wrapProgram $out/bin/qgis \
>        --prefix PATH : ${lib.makeBinPath [ grass ]}
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    wrapProgram $out/QGIS.app/Contents/MacOS/QGIS \
> +      --prefix PATH : ${lib.makeBinPath [ grass ]}

Perhaps we can avoid the duplication here by setting a `exe` variable, which is platform dependent, then referencing that in `wrapProgram`?
