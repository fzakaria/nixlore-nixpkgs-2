From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttmkfdir: fix cross
Date: Tue, 18 Oct 2022 13:06:12 +0000
Message-ID: <196587.rc998189933@nixpkgs.nixlore.dev>
In-Reply-To: <196587.rc998177494@nixpkgs.nixlore.dev>
References: <196587@nixpkgs.nixlore.dev> <196587.rc998177494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196587#discussion_r998189933
X-GitHub-Login: yu-re-ka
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

good point! that works too
