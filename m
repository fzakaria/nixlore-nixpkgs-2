From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Mon, 30 Jan 2023 00:22:05 +0000
Message-ID: <119362.rc1090087743@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090058250@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090058250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090087743
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -57,54 +78,40 @@ in (buildEnv {
> [...]
> -    export TEXMFCNF="$out/share/texmf/web2c"
> +    TEXMFDIST="${texmf}/share/texmf"
> +    export PATH="$out/bin:$TEXMFDIST/share/texmf/scripts/texlive:$PATH"
> +    export PERL5LIB="$TEXMFDIST/share/texmf/scripts/texlive:${bin.core.out}/share/texmf-dist/scripts/texlive"
>      TEXMFSYSCONFIG="$out/share/texmf-config"
>      TEXMFSYSVAR="$out/share/texmf-var"
> -    export PERL5LIB="$out/share/texmf/scripts/texlive:${bin.core.out}/share/texmf-dist/scripts/texlive"
> +    export TEXMFCNF="$TEXMFSYSVAR/web2c"

PS: on second thought, the behaviour of Kpathsea means we can simply write the relevant variables in a new empty `texmf.cnf`, instead of using sed and regular expressions. But I was trying to keep this PR on point – this is rather something to try and test carefully in the future.
