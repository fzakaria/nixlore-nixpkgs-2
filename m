From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 05 Feb 2023 19:31:13 +0000
Message-ID: <119362.rc1096794430@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090057696@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090057696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1096794430
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -38,16 +38,37 @@ let
> [...]
>    name = "texlive-${extraName}-${bin.texliveYear}${extraVersion}";
>  
> -  extraPrefix = "/share/texmf";
> +  texmf = (buildEnv {
> +    name = "${name}-texmf";
> +
> +    paths = pkgList.nonbin;
> +    extraPrefix = "/share/texmf";

Ok, so Debian does move the man pages in MANPATH, which means we should too. I have also found an even better `buildEnv` to have man and info pages linked with less `extraPrefix` nonsense. I'll push after all the tests are happy.
