From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pillow: Add libxcb support, convert to generic; pythonPackages.pillow-simd: Init at 7.0.0.post3
Date: Wed, 06 Jan 2021 09:44:14 +0000
Message-ID: <108098.rc552470655@nixpkgs.nixlore.dev>
In-Reply-To: <108098.rc552459523@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev> <108098.rc552459523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098#discussion_r552470655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4688,9 +4688,14 @@ in {
>    else
>      callPackage ../development/python-modules/pillow {
>        inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
> -      inherit (pkgs.xorg) libX11;
> +      inherit (pkgs.xorg) libX11 libxcb;
>      };
>  
> +  pillow-simd = callPackage ../development/python-modules/pillow-simd {

I couldn't find anything that does that. Yeah they can end up in the same PYTHONPATH but people just need to be careful.
