From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttmkfdir: fix cross
Date: Tue, 18 Oct 2022 12:57:57 +0000
Message-ID: <196587.rc998177494@nixpkgs.nixlore.dev>
In-Reply-To: <196587.patch.5b000479841e@nixpkgs.nixlore.dev>
References: <196587@nixpkgs.nixlore.dev> <196587.patch.5b000479841e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196587#discussion_r998177494
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttmkfdir/default.nix b/pkgs/tools/misc/ttmkfdir/default.nix
> @@ -20,11 +20,23 @@ stdenv.mkDerivation {
> [...]
> +    substituteInPlace Makefile \
> +      --replace "libtool " "${libtool}/bin/libtool " \
> +      --replace "CXX=" "#CXX=" \
> +      --replace "freetype-config" "${stdenv.cc.targetPrefix}pkg-config freetype2"
>    '';
>  
> -  buildInputs = [freetype fontconfig libunwind libtool flex bison];
> +  makeFlags = [ "DESTDIR=$out" "BINDIR=/bin" ];

How about this as an alternative to patching CXX?
```suggestion
  makeFlags = [ "DESTDIR=$out" "BINDIR=/bin" "CXX=${stdenv.cc.targetPrefix}c++" ];
```
