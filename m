From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Thu, 03 Feb 2022 17:24:42 +0000
Message-ID: <157862.rc798802528@nixpkgs.nixlore.dev>
In-Reply-To: <157862.rc797935781@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.rc797935781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r798802528
X-GitHub-Login: willcohen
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

On this point, even without being able to build, @hexagonal-sun do you know if there is a way to disable the automatic wrapping of all the dylibs without removing `makeWrapper` entirely? (I assume that you may have dealt with this in #131891). If not, to actually get this to work I may actually need to remove makeWrapper on darwin and just manually do what make-wrapper.sh does, so it only applies to this one executable, rather than to all the files in the .app.
