From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 17:50:29 +0000
Message-ID: <118269.rc605840715@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.1c32fa7660fe@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.1c32fa7660fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605840715
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspectrum/default.nix b/pkgs/development/libraries/libspectrum/default.nix
> @@ -13,12 +13,13 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = true;
>  
>    meta = with lib; {
>      homepage = "http://fuse-emulator.sourceforge.net/libspectrum.php";
>      description = "ZX Spectrum input and output support library";
>      license = licenses.gpl2Plus;
> -    platforms = platforms.linux;
> +    platforms = with platforms; darwin ++ linux;

Doesn't depend on FUSE, but upstream supports Darwin nonetheless.
