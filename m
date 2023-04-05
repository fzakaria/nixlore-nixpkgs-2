From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Wed, 05 Apr 2023 20:21:54 +0000
Message-ID: <224855.rc1158972731@nixpkgs.nixlore.dev>
In-Reply-To: <224855.patch.fbc69ad1983e@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev> <224855.patch.fbc69ad1983e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855#discussion_r1158972731
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -241,6 +241,10 @@ in (buildEnv {
>      then
>        faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex --output-directory="$TEXMFSYSVAR"/web2c/luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
>      fi
> +    if [[ -f "$TEXMFSYSVAR"/web2c/luatex/dvilualatex.fmt ]]

Should we just stick `faketime` in front of `fmtutil`? I don't like that we are now rebuilding three formats that have just been built (sure, only 3 out of 59, but still). We have no guarantee that this list is or remains exhaustive anyway, so I say we go all in, and hope for the best.
