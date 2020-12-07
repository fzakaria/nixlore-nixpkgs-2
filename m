From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gatling: 0.15 -> 0.16
Date: Mon, 07 Dec 2020 22:15:42 +0000
Message-ID: <105830.rc537874130@nixpkgs.nixlore.dev>
In-Reply-To: <105830.rc537793886@nixpkgs.nixlore.dev>
References: <105830@nixpkgs.nixlore.dev> <105830.rc537793886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105830#discussion_r537874130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation {
>  
>    buildInputs = [ libowfat zlib ];
>  
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace 'LIBOWFAT_HEADERS=$(PREFIX)/libowfat' 'LIBOWFAT_HEADERS=${libowfat}/include/libowfat' \
> +      --replace 'LIBOWFAT_LIBRARY=$(PREFIX)/libowfat' 'LIBOWFAT_LIBRARY=${libowfat}/lib'
> +  '';

makeFlags are not passed environment variables but via argv and should override `=` assignments.
