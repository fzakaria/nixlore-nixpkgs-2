From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Mon, 30 Jan 2023 00:01:46 +0000
Message-ID: <119362.rc1090082477@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090057696@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090057696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090082477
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

> if those man/info directories are even needed

AFAIU, the point is that some `doc` packages contain man pages, and either you override MANPATH, or add a symlink to make those available. I suppose alternatively, one can use texdoc to look them up (and we fixed texdoc some time ago).

I suggest to keep this conversation unresolved, while I figure out what Debian does. If they put the docs in the MANPATH, I say we do this in nixpkgs too.
