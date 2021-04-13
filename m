From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Tue, 13 Apr 2021 20:16:52 +0000
Message-ID: <119362.rc612747467@nixpkgs.nixlore.dev>
In-Reply-To: <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r612747467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -252,13 +250,23 @@ in (buildEnv {
> [...]
> -    for d in {man,info}; do
> -      [[ -e "./share/texmf/doc/$d" ]] || continue;
> -      (
> -        mkdir -p "./share/$d" && cd "./share/$d"
> -        ln -s -t . ../texmf/doc/"$d"/*
> -      )
> +    for t in {texmf,texmf-dist}; do
> +      for d in {man/man1,man/man5}; do

```suggestion
      for d in man/man{1,5}; do
```
