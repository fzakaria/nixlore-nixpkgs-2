From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Thu, 03 Feb 2022 19:14:55 +0000
Message-ID: <157862.rc798889994@nixpkgs.nixlore.dev>
In-Reply-To: <157862.rc797935781@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.rc797935781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r798889994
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

I could be wrong, but I don't think that `makeWrapper` actually does anything with dylibs? AFAICS `makeWrapper` allows you to call `wrapProgram`, as you've done here, which wraps a single executable.  There is `fixDarwinDylibNames` which is imported in this file.  Maybe that's what is causing your issue?
