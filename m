From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] volk: 2.4.1 -> 2.5.0
Date: Mon, 28 Jun 2021 18:27:13 +0000
Message-ID: <128494.c869917487@nixpkgs.nixlore.dev>
In-Reply-To: <128494@nixpkgs.nixlore.dev>
References: <128494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128494#issuecomment-869917487
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not related to the update, but the Darwin build should succeed I think with:
> 
> ```diff
> diff --git i/pkgs/development/libraries/volk/default.nix w/pkgs/development/libraries/volk/default.nix
> index 574a90d2272..6a6cccdd47d 100644
> --- i/pkgs/development/libraries/volk/default.nix
> +++ w/pkgs/development/libraries/volk/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      })
>    ];
>    cmakeFlags = lib.optionals (!enableModTool) [ "-DENABLE_MODTOOL=OFF" ];
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isDarwin ''
>      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libvolk.so)
>    '';
>  
> ```

`stdenv.isDarwin` or `!stdenv.isDarwin`? Using `stdenv.isDarwin` won't cause any effect on darwin (but it will on linux)
