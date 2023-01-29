From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 21:58:11 +0000
Message-ID: <119362.rc1090058564@nixpkgs.nixlore.dev>
In-Reply-To: <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.patch.40a8b1a8053e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090058564
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -57,54 +78,40 @@ in (buildEnv {
> [...]
>      # patch texmf-local -> $out/share/texmf-local
> +    # patch texmf.cnf   -> $TEXMFSYSVAR/web2c/texmf.cnf
>      # TODO: perhaps do lua actions?
>      # tried inspiration from install-tl, sub do_texmf_cnf
>    ''
> -    if [ -e "$TEXMFCNF/texmfcnf.lua" ]; then
> +    mkdir -p "$TEXMFCNF"
> +    if [ -e "$TEXMFDIST/web2c/texmfcnf.lua" ]; then

Okay, here you create an empty `TEXMFCNF` and process over couple files into it. Is there anything else left over in `TEXMFDIST/web2c`? Anything else is expected to appear there?
