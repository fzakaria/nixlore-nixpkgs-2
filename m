From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 07:24:19 +0000
Message-ID: <112147.rc571570665@nixpkgs.nixlore.dev>
In-Reply-To: <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571570665
X-GitHub-Login: mkg20001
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

it works without that - I guess it can be deleted but need a second opinion
