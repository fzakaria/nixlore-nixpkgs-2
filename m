From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 14:11:05 +0000
Message-ID: <228196.c1523491385@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1523491385
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @apfelkuchen6 If you give me the steps, I have an aarch64-darwin system I can test on

That would be great.
If the the following succeeds, it should also work on Darwin:
```
cd $(mktemp -d)
nix --experimental-features 'nix-command flakes' build github:apfelkuchen6/nixpkgs/texlive-xetex-fonts#texlive.combined.scheme-medium
cat > test.tex <<EOF
\documentclass{article}
\usepackage{fontspec}
\setmainfont{TeX Gyre Termes}
\begin{document}
This is a test document.
\end{document}
EOF
./result/bin/xelatex test.tex
```
