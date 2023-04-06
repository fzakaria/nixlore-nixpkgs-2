From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Thu, 06 Apr 2023 12:13:50 +0000
Message-ID: <224855.rc1159714508@nixpkgs.nixlore.dev>
In-Reply-To: <224855.rc1158972731@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev> <224855.rc1158972731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855#discussion_r1159714508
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

I don't think we necessarily need the frozen time mode – faketime says

> If the started process itself starts other (child) processes, they by default will start with the specified start-at-date again.

So when calling `faketime fmtutil`, each format is supposed to start from `SOURCE_DATE_EPOCH`. Could you please try @apfelkuchen6 and see if you get identical formats?

(I am worried about using the frozen clock. Bizarre bugs could slip through, unlikely as it may be, and we don't have the infrastructure to spot them. E.g. we shipped wrong hyphenation config for years, and nobody ever complained!)
