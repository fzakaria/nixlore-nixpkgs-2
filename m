From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] imagemagick: unbreak for aarch64
Date: Fri, 01 Oct 2021 16:09:54 +0000
Message-ID: <140077.rc720372717@nixpkgs.nixlore.dev>
In-Reply-To: <140077.patch.91e9300d32fe@nixpkgs.nixlore.dev>
References: <140077@nixpkgs.nixlore.dev> <140077.patch.91e9300d32fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140077#discussion_r720372717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
> @@ -50,8 +52,12 @@ stdenv.mkDerivation rec {
> [...]
>      [ zlib fontconfig freetype ghostscript
> -      libjxl liblqr1 libpng libtiff libxml2 libheif djvulibre
> +      liblqr1 libpng libtiff libxml2 libheif djvulibre
>      ]
> +    # libjxl is broken on aarch64 (see meta.broken in libjxl) for now,
> +    # let's disable it for now to unbreak the imagemagick build.
> +    ++ lib.optionals (!stdenv.hostPlatform.isAarch64)
> +      [ libjxl ]

```suggestion
    ++ lib.optionals (!stdenv.isAarch64) [ libjxl ]
```

yes, all the other occurrences of this are also wrong but you did not touch them.
