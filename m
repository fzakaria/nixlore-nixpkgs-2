From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Mon, 10 Jan 2022 10:26:08 +0000
Message-ID: <153476.rc781057530@nixpkgs.nixlore.dev>
In-Reply-To: <153476.rc779924001@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev> <153476.rc779924001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#discussion_r781057530
X-GitHub-Login: vlaci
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

Nice catch
