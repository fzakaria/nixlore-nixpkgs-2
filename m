From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:43:33 +0000
Message-ID: <119362.rc1090078873@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090058564@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090058564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090078873
X-GitHub-Login: xworld21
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

As above, if we don't copy something over, the original will still be read from `TEXMFDIST`.
