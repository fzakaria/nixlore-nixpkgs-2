From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 21:26:58 +0000
Message-ID: <142602.rc743215275@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.74dbb75ea436@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.74dbb75ea436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r743215275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -41,11 +41,16 @@ stdenv.mkDerivation {
> [...]
> +  ];
>  
>    buildInputs = [
> -    libpng libjpeg expat bison libtool fontconfig gd gts libdevil flex pango
> -    gettext
> +    libpng libjpeg expat fontconfig gd gts libdevil pango bash
>    ] ++ optionals (xorg != null) (with xorg; [ libXrender libXaw libXpm ])
>      ++ optionals (stdenv.isDarwin) [ ApplicationServices ];

```suggestion
    ++ optionals stdenv.isDarwin [ ApplicationServices ];
```
