From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Thu, 06 Jan 2022 23:04:27 +0000
Message-ID: <153476.rc779924001@nixpkgs.nixlore.dev>
In-Reply-To: <153476.patch.66ea96f9421d@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev> <153476.patch.66ea96f9421d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#discussion_r779924001
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -100,12 +107,21 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  postPatch = ''
> +    substituteInPlace Makefile.in \
> +      --replace "\$(DESTDIR)\$(PYTHON_SITE_PKG)" "$out/${python.sitePackages}"

This should also probably be made `lib.optionalString` too else it wouldn't be possible to build an `unbound` without supplying a `python` to fill in this value. There could also a small risk of accidentally leaving a reference to python in the output even in non-python builds.
