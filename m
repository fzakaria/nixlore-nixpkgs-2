From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Tue, 29 Mar 2022 19:38:18 +0000
Message-ID: <165322.rc837845896@nixpkgs.nixlore.dev>
In-Reply-To: <165322.rc837843191@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev> <165322.rc837843191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#discussion_r837845896
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +
>    enableParallelBuilding = true;
>  
> -  # https://trac.osgeo.org/geos/ticket/993
> -  configureFlags = lib.optional stdenv.isAarch32 "--disable-inline";
> +  postPatch = ''
> +    substituteInPlace tools/geos-config.in \
> +      --replace "@libdir@" "@prefix@/lib" \

I got as far as noting that valhalla is getting stuck with 3.10.x for brew users with https://github.com/valhalla/valhalla/issues/3388, but it doesn't seem totally resolved with them either, leading me to figure the best case was to just leave valhalla with 3.9 and let the rest move forward for now.
