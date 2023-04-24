From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Mon, 24 Apr 2023 00:32:35 +0000
Message-ID: <227803.rc1174680539@nixpkgs.nixlore.dev>
In-Reply-To: <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1174680539
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -311,5 +336,3 @@ in (buildEnv {
>    ''
>    ;
>  }).overrideAttrs (_: { allowSubstitutes = true; })
> -# TODO: make TeX fonts visible by fontconfig: it should be enough to install an appropriate file
> -#       similarly, deal with xe(la)tex font visibility?

the mere existence of this fontconfig file does not really change anything, xelatex still won't find texlive fonts:
```
➜ cat b.tex 
\documentclass{article}
\usepackage{mwe,fontspec}
\setmainfont{STIX Two Text}
\begin{document}
\Blinddocument
\end{document}

ulli on pumpkin nixpkgs (b737e7f) [$] 
➜ ./result/bin/xelatex b.tex
This is XeTeX, Version 3.141592653-2.6-0.999994 (Web2C 2022/nixos.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
(./b.tex
[...]
(/nix/store/g3r3yhkbaar2syfjdhlbhair1nw43kkw-texlive-combined-full-2022.2022122
7-texmfdist/tex/latex/fontspec/fontspec.cfg)))

! Package fontspec Error: The font "STIX Two Text" cannot be found.

For immediate help type H <return>.
 ...                                              
                                                  
l.4 \begin
          {document}
? X
No pages of output.
Transcript written on b.log.
```
To fix this, this fontconfig file would have to be included in the system's fontconfig (which obviously cannot be done from the derivation, but we could provide a nixos module that does this or just adds $TEXMFDIST/fonts to `fonts.fonts`) or passed in the `FONTCONFIG_FILE` environment variable:
```
✗ FONTCONFIG_FILE=$(realpath result/share/texmf-var/fonts/conf/texlive-fontconfig.conf) xelatex b.tex
This is XeTeX, Version 3.141592653-2.6-0.999994 (Web2C 2022/nixos.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
[...]
Output written on b.pdf (16 pages).
Transcript written on b.log.
```
But we cannot wrap xe[la]tex with this since this would prevent the usage of system fonts, i.e. completely invert the current behaviour (XeTeX finds system fonts, but no texlive fonts). [edit: but wrapping with a custom fontconfig that includes the system one in `/etc` again is an option, I think.]

Not sure whether adding a nixos module with the sole purpose of adding something to the font search path is apporiate, but we should probably document somewhere visible how to make texlive fonts visible to fontconfig/xetex (maybe the `longDescription` field of the combined derivations, it appears rather visibly on search.nixos.org). This is not only useful for xetex users (apparently these still exist), but also for users of other typesetting software.

In any case, this is hardly related to this PR
