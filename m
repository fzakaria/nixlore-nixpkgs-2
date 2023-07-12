From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Wed, 12 Jul 2023 21:31:40 +0000
Message-ID: <225503.rc1261744767@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.01af940407e4@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.01af940407e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1261744767
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
> @@ -39789,15 +41164,56 @@ texlive-scripts = {
> [...]
> +  "fmtutil-sys"
> +  "fmtutil-user"
> +  "man"
> +  "mktexfmt"
> +  "mktexmf"
> +  "mktexpk"
> +  "mktextfm"
> +  "rungs"

I just stumpled upon another bug this PR fixes. Currently ps specials (?) are broken in dvipdfmx (and thus also xetex) because dvipdfmx sifts them through ghostscript using the `rungs` wrapper script -- which we didn't package. Thus
```nix
dvipdfmx = runCommand "texlive-test-dvipdfmx" {
  nativeBuildInputs = [ (with texlive; combined.scheme-full) ];
  input = builtins.toFile "dvipdfmx-sample.tex" ''
    \documentclass[12pt]{article}
    \usepackage[dvipdfmx]{graphics}
    \begin{document}
    \includegraphics{example-image-a.eps}
    \end{document}
  '';
} ''
  cp $input document.tex

  latex document.tex
  dvipdfmx -vvvv document.dvi

  mkdir "$out"
  mv document* "$out"/
'';
```
failed with something like
```
dvipdfmx:warning: Filtering file via command -->rungs -q -dSAFER -dNOPAUSE -dBATCH -dEPSCrop -sPAPERSIZE=a0 -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dAutoFilterGrayImages=false -dGrayImageFilter=/FlateEncode -dAutoFilterColorImages=false -dColorImageFilter=/FlateEncode -dAutoRotatePages=/None -sOutputFile='/build/dvipdfm-x.0414c522dac65f0e190d029fd531f8ec' '/nix/store/vyv2s97b0kzb3cp153sfija9l21y3g85-texlive-combined-full-2022-final-texmfdist/tex/latex/mwe/example-image-a.eps' -c quit<-- failed.
dvipdfmx:warning: Image format conversion for "/nix/store/vyv2s97b0kzb3cp153sfija9l21y3g85-texlive-combined-full-2022-final-texmfdist/tex/latex/mwe/example-image-a.eps" failed...
```
I'm kind of shocked that this went unnoticed for so long. Great that this is fixed!
