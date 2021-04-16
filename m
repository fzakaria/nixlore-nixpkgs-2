From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Fri, 16 Apr 2021 18:12:35 +0000
Message-ID: <119362.rc615037957@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc614746659@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc614746659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r615037957
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -38,16 +38,34 @@ let
> [...]
> +    paths = pkgList.nonbin;
> +    postBuild =
> +    # link info and man pages
> +    ''
> +      for d in {info,man}; do
> +        [[ -e "$out/share/texmf/doc/$d" ]] && ln -s "texmf/doc/$d" "$out/share/$d"
> +      done
> +    '';

If I understand correctly (both the question and `texlive.combine`), not in the way the packages are generated. For this `buildEnv`, each package is bringing only one output.
