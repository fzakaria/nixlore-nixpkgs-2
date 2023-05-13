From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 22:08:22 +0000
Message-ID: <227803.rc1193045453@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1178530176@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1178530176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1193045453
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -195,7 +209,6 @@ in (buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --prefix PATH : "${gnused}/bin:${gnugrep}/bin:${coreutils}/bin:$out/bin:${perl}/bin" \
> -        --prefix PERL5LIB : "$PERL5LIB" \

Unfortunately the newly added `tlmgr` doesn't work due to a similar reason. It fails to correctly populate the perl include path and hence doesn't find `TeXLive/TLConfig.pm`. It uses a slightly different mechanism than fmtutil -- it doesn't use `kpsewhich` from path, but (unsuccessfully) tries to find it relative to its own location. Fixing this might require some patching (or adding `PERL5LIB=$TEXMFROOT/tlpkg` to the wrapper again).

I checked execution of all the perl scripts to make sure removing `PERL5LIB` from the wrapper doesn't introduce any breakages and all the scripts that don't start because of missing perl modules also did so prior to this change (they are `ulqda`, `svn-multi`, `pdfannotextractor`, `kanji-fontmap-creator`, `ketcindy`, `ctan-o-mat`, `ctanupload`, `bibzbladd`, `bibmradd`, `bibdoiadd` and `bbl2bib`).

So merging this as is is fine by me, tlmgr can also be fixed later. It's close to useless without tlpdb anyway (while `--usermode` appears the work fine, `init-usertree` doesn't, so it can only be used with tlmgr usertrees that have been created manually or with other texlive installations).
