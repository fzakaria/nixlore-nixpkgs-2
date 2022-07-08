From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucenepp: fix libdir for pkgconfig
Date: Fri, 08 Jul 2022 06:59:28 +0000
Message-ID: <173015.rc916519493@nixpkgs.nixlore.dev>
In-Reply-To: <173015.rc914603612@nixpkgs.nixlore.dev>
References: <173015@nixpkgs.nixlore.dev> <173015.rc914603612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173015#discussion_r916519493
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lucene++/default.nix b/pkgs/development/libraries/lucene++/default.nix
> @@ -17,6 +17,14 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    substituteInPlace src/config/core/liblucene++.pc.in \
> +      --replace "libdir=@LIB_DESTINATION@" "libdir=\''${prefix}/lib" \
> +      --replace "-L@LIB_DESTINATION@" "-L\''${libdir}"
> +
> +    substituteInPlace src/config/contrib/liblucene++-contrib.pc.in \
> +      --replace "libdir=@LIB_DESTINATION@" "libdir=\''${prefix}/lib" \
> +      --replace "-L@LIB_DESTINATION@" "-L\''${libdir}"

It has fixed in https://github.com/luceneplusplus/LucenePlusPlus/commit/39cd44bd54e918d25ee464477992ad0dc234dcba

And header files (https://github.com/NixOS/nixpkgs/pull/171009) should fixed in https://github.com/luceneplusplus/LucenePlusPlus/commit/ad09039199eca46183f1c4794e531df62491bb48 ,but it can't apply to [rel_3.0.8](https://github.com/luceneplusplus/LucenePlusPlus/releases/tag/rel_3.0.8) version （missing multiple commits）
