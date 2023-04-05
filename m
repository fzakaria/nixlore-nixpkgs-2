From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Wed, 05 Apr 2023 23:34:31 +0000
Message-ID: <224855.rc1159126362@nixpkgs.nixlore.dev>
In-Reply-To: <224855.rc1158972731@nixpkgs.nixlore.dev>
References: <224855@nixpkgs.nixlore.dev> <224855.rc1158972731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224855#discussion_r1159126362
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -241,6 +241,10 @@ in (buildEnv {
>      then
>        faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex --output-directory="$TEXMFSYSVAR"/web2c/luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini
>      fi
> +    if [[ -f "$TEXMFSYSVAR"/web2c/luatex/dvilualatex.fmt ]]

This list is should be exhaustive for *texlive.combined.scheme-basic*. For texlive.combined.scheme-full, the following paths also don't reproduce:
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/web2c/tex/lollipop.fmt
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/web2c/luahbtex/lualatex-dev.fmt
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/web2c/luatex/dvilualatex-dev.fmt
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/7c7f8d725b1e9c75a3e798cb52b47225/trees/34e907e83e4734fdd0891aeea1ce848e.lua
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/7c7f8d725b1e9c75a3e798cb52b47225/trees/34e907e83e4734fdd0891aeea1ce848e.luc
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/7c7f8d725b1e9c75a3e798cb52b47225/trees/a3b666420e9dc4eaa86220c3fed48806.lua
- /nix/store/8mnl94r0vcrlm7f41z92d5hlvl7akhry-texlive-combined-full-2022.20221227/share/texmf-var/luatex-cache/context/7c7f8d725b1e9c75a3e798cb52b47225/trees/a3b666420e9dc4eaa86220c3fed48806.luc

The first three appear to reproduce when running fmtutil in “frozen time mode” (`fmtutil -f '1970-01-01 00:00:01'`), the current invocating only rewinds the clock to $SOURCE_DATE_EPOCH (1980-01-01 since there is no source?) and keeps it running, which does not suffice for building all the formats at once (which can easily take a minute). The remaining paths are produced by `mtxrun --generate` and also contain randomness in the form of uuids, so they cannot be made reproducible as easily.

Using `faketime` for `fmtutil` is probably significantly more readable and slightly faster than rebuilding all 6 problematic formats individually and still appears to work fine, so it's probably preferable. I'd be fine with either solution though.
