From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Tue, 29 Mar 2022 19:34:29 +0000
Message-ID: <165322.rc837843191@nixpkgs.nixlore.dev>
In-Reply-To: <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev> <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#discussion_r837843191
X-GitHub-Login: kirillrdy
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

maybe its still worth investigating what actually sets `@libdir@` and `@includedir@` to wrong values
maybe that will fix the other issues `valhalla`
if i get some free time today I'll have a look at `valhalla`, but don't want to block this from getting merged
