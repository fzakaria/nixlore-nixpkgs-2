From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 18:12:27 +0000
Message-ID: <112147.rc571659922@nixpkgs.nixlore.dev>
In-Reply-To: <112147.rc571570665@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.rc571570665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571659922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -114,22 +110,18 @@ stdenv.mkDerivation rec {
> [...]
> -
>    configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" "--enable-gtk-doc=no" ];
>  
>    postPatch = ''
> -    substituteInPlace src/Makefile.am \
> -      --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
> -    patchShebangs autogen.sh
> +    # substituteInPlace src/Makefile.am \

the build system is meson so the file doesn't exist. can be removed
