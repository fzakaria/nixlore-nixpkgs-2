From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 21:51:06 +0000
Message-ID: <119362.rc1090057696@nixpkgs.nixlore.dev>
In-Reply-To: <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090057696
X-GitHub-Login: veprbl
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

It's unfortunate that the current fixed-hash packages don't have this prefix. Your motivation for not implementing that was to avoid breaking backwards-compatibility, right? This extra level of indirection doesn't look super appealing, though.
