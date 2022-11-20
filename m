From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Sun, 20 Nov 2022 15:31:00 +0000
Message-ID: <201182.rc1027308518@nixpkgs.nixlore.dev>
In-Reply-To: <201182.rc1027303838@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.rc1027303838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1027308518
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -146,7 +146,9 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
>      ++ lib.optionals withX
>        [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg giflib libtiff libXft
>          gconf cairo ]
> -    ++ lib.optionals (withX || withNS) [ librsvg ]
> +    ++ lib.optionals withPgtk
> +      [ libXpm libpng libjpeg giflib libtiff ]

I understand [it's for parsing the XPM image format](https://gitlab.freedesktop.org/xorg/lib/libxpm). NixOS packages it under `xorg.`, but it's not X-specific.
