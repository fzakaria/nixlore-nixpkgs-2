From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Wed, 18 Nov 2020 17:05:05 +0000
Message-ID: <104185.c729817520@nixpkgs.nixlore.dev>
In-Reply-To: <104185@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#issuecomment-729817520
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I just tested it and latexmk builds the document properly:

[doc.pdf](https://github.com/NixOS/nixpkgs/files/5561538/doc.pdf)
![Screenshot 2020-11-18 at 20 04 32](https://user-images.githubusercontent.com/6209627/99562540-478d0b80-29d9-11eb-816f-e6f56c3bb585.png)

---

I didn't investigate the way it detects the necessity to rebuild though...

  latexmk log
```
Latexmk: This is Latexmk, John Collins, 26 Dec. 2019, version: 4.67.
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex': The following rules & subrules became out-of-date:
      'pdflatex'
------------
Run number 1 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -recorder  "doc.tex"'
------------
This is pdfTeX, Version 3.14159265-2.6-1.40.21 (TeX Live 2020) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./doc.tex
LaTeX2e <2020-02-02> patch level 5
L3 programming layer <2020-03-06>
(/usr/local/texlive/2020/texmf-dist/tex/latex/base/article.cls
Document Class: article 2019/12/20 v1.4l Standard LaTeX document class
(/usr/local/texlive/2020/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2020/texmf-dist/tex/latex/l3backend/l3backend-pdfmode.def)
(./doc.aux)
No file doc.toc.
[1{/usr/local/texlive/2020/texmf-var/fonts/map/pdftex/updmap/pdftex.map}]
(./doc.aux) )</usr/local/texlive/2020/texmf-dist/fonts/type1/public/amsfonts/cm
/cmbx12.pfb></usr/local/texlive/2020/texmf-dist/fonts/type1/public/amsfonts/cm/
cmr12.pfb>
Output written on doc.pdf (1 page, 16870 bytes).
Transcript written on doc.log.
=== TeX engine is 'pdfTeX'
Latexmk: Missing input file: 'doc.toc' from line
  'No file doc.toc.'
Latexmk: Log file says output to 'doc.pdf'
Latexmk: applying rule 'pdflatex'...
Rule 'pdflatex': File changes, etc:
   Changed files, or newly in use since previous run(s):
      'doc.aux'
      'doc.toc'
------------
Run number 2 of rule 'pdflatex'
------------
------------
Running 'pdflatex  -recorder  "doc.tex"'
------------
This is pdfTeX, Version 3.14159265-2.6-1.40.21 (TeX Live 2020) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
(./doc.tex
LaTeX2e <2020-02-02> patch level 5
L3 programming layer <2020-03-06>
(/usr/local/texlive/2020/texmf-dist/tex/latex/base/article.cls
Document Class: article 2019/12/20 v1.4l Standard LaTeX document class
(/usr/local/texlive/2020/texmf-dist/tex/latex/base/size12.clo))
(/usr/local/texlive/2020/texmf-dist/tex/latex/l3backend/l3backend-pdfmode.def)
(./doc.aux) (./doc.toc) [1{/usr/local/texlive/2020/texmf-var/fonts/map/pdftex/u
pdmap/pdftex.map}] (./doc.aux) )</usr/local/texlive/2020/texmf-dist/fonts/type1
/public/amsfonts/cm/cmbx12.pfb></usr/local/texlive/2020/texmf-dist/fonts/type1/
public/amsfonts/cm/cmr12.pfb>
Output written on doc.pdf (1 page, 16892 bytes).
Transcript written on doc.log.
=== TeX engine is 'pdfTeX'
Latexmk: Log file says output to 'doc.pdf'
Latexmk: All targets () are up-to-date
```
