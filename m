From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 16 Jul 2023 10:47:21 +0000
Message-ID: <225503.rc1264659574@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1264561396@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1264561396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1264659574
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -126,7 +127,7 @@ in (buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --inherit-argv0 \
> -        --prefix PATH : "${lib.makeBinPath [ coreutils gawk ]}:$out/bin" \
> +        --prefix PATH : "${lib.makeBinPath (lib.optional needsGhostscript ghostscript)}:$out/bin" \

The uses of awk and coreutils are sometimes only in codepaths not executed in the tests -- grepping the tree for g?awk, sed and grep (with a lot of files excluded, there might be more), I find a couple of scripts where they're missing:
awk: 
 * ~dvipsconfig (addpsctrl)~ (not in binfiles)
 * listbib
 * listings-ext
 * pdfjam
 * texlive-scripts-extra (texlinks,texconfig)
 * texlive-scripts (mktexpk, mktexlsr)
 
grep:
 * git-latexdiff
 * l3build
 * logicpuzzle
 * ltxfileinfo
 * pdfjam
 * pdftex-quiet
 * pdfxup
 * texlive-scripts-extra (texlinks,texconfig)
 * texlive-scripts (mktextfm,mktexpk)
 
 sed:
 * bibexport
 * checklistings
 * dtxgen
 * git-latexdiff
 * installfont
 * latexdiff (latexdiff-vc.pl)
 * logicpuzzle
 * pagelayout (textestvis)
 * pdfjam
 * pgfplots (pgf2pdf.sh)
 * pst2pdf
 * simpdftex

I haven't checked for coreutils. Ideally, we still have all the dependencies inside the bin containers to allow standalone usage without a combined texlive env -- but also blanket-adding coreutils, grep , sed and awk in the wrappers to be on the safe side doesn't really hurt. Reallistically no one will have a system without them anyway, so the increase in closure size for combined environments where nothing pulls them in (which don't really make sense anyway) doesn't really matter.
