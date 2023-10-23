From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira-code: don't use variable font
Date: Mon, 23 Oct 2023 14:34:08 +0000
Message-ID: <123220.c1775344497@nixpkgs.nixlore.dev>
In-Reply-To: <123220@nixpkgs.nixlore.dev>
References: <123220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123220#issuecomment-1775344497
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necrobumping the pull request, but I can reproduce the issue on master again.
```latex
\documentclass{article}
\usepackage{fontspec}\setmonofont{Fira Code}
\begin{document}
Let's test the “programming ligatres” \verb|hello <> === ok nein|.
\end{document}
```
``` bash
nix shell 'nixpkgs/master#texlive.combined.scheme-full'
latexmk -pdf -xelatex test.tex
```
Fails with:
```
------------
Running 'xdvipdfmx -E -o "test.pdf"  "test.xdv"'
------------
test.xdv -> test.pdf
[1
xdvipdfmx:warning: Invalid TTC index (not TTC font): /nix/store/3nvjhw65a3vqf411g0w3nyyjmmwlxc75-fira-code-6.2/share/fonts/truetype/FiraCode-VF.ttf
xdvipdfmx:fatal: Invalid font: -1 (1)

No output PDF file written.
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  xdvipdfmx: Command for 'xdvipdfmx' gave return code 256
```
