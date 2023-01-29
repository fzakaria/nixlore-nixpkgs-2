From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:37:45 +0000
Message-ID: <119362.rc1090077470@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090057696@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090057696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090077470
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

The ideal solution would be of course to have no `extraPrefix`, and no rebuilding of the fixed output bits (then we could just point `TEXMFDIST` to `${texmf}`). However, we also need to generate `/share/man`, `/share/info` in the `texmf` derivation, hence the approach I have taken here.
