From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 23:10:07 +0000
Message-ID: <142602.rc743263926@nixpkgs.nixlore.dev>
In-Reply-To: <142602.rc743215173@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.rc743215173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r743263926
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -41,11 +41,16 @@ stdenv.mkDerivation {
> [...]
> +    flex
> +  ];
>  
>    buildInputs = [
> -    libpng libjpeg expat bison libtool fontconfig gd gts libdevil flex pango
> -    gettext
> +    libpng libjpeg expat fontconfig gd gts libdevil pango bash
>    ] ++ optionals (xorg != null) (with xorg; [ libXrender libXaw libXpm ])

graphviz still doesn't cross compile so i'll have to make a separate pr for that so i'll do some refactoring in it
