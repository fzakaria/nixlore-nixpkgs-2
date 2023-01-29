From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:56:39 +0000
Message-ID: <119362.rc1090081627@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090057696@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090057696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090081627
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

I don't see the issue with rebuilding the fixed output bits. We'll need to update hashes. Backwards compatibility with custom packages can be provided by marking updated packages with an attribute like `__prefixIncluded = true`.

Also, it's not clear if those man/info directories are even needed. That piece of code was in the original version
https://github.com/NixOS/nixpkgs/commit/22fd6e1e4c52f8ab0651409812f9c53a59c1077c#diff-ab5e9b3939fcfd8e5a6e15cab07662787121eb16d7a7f92760d48941fbc90802R186-R192
But there is no comment as to what requires it.
