From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: build pgtk variant with full image support
Date: Sun, 20 Nov 2022 14:57:38 +0000
Message-ID: <201182.rc1027303838@nixpkgs.nixlore.dev>
In-Reply-To: <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
References: <201182@nixpkgs.nixlore.dev> <201182.patch.b42d97f572ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201182#discussion_r1027303838
X-GitHub-Login: Atemu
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

What is libXpm for? That sounds like an x11-specific library, no?
