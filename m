From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Mon, 21 Nov 2022 10:26:30 +0000
Message-ID: <201182.rc1027832473@nixpkgs.nixlore.dev>
In-Reply-To: <201182.rc1027784516@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.rc1027784516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1027832473
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -144,9 +144,10 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
>      ++ lib.optionals withX
> -      [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg giflib libtiff libXft
> -        gconf cairo ]
> -    ++ lib.optionals (withX || withNS) [ librsvg ]
> +      [ xlibsWrapper libXaw Xaw3d gconf cairo ]
> +    ++ lib.optionals (withX || withPgtk)
> +      [ libXpm libpng libjpeg giflib libtiff ]
> +    ++ lib.optionals (withX || withNS || withPgtk ) [ librsvg ]

This library was already excluded from the NS build. I don't use a Mac, so I can't do any test in that regard. Maybe this should be left for another PR?
