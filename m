From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-minimal: can't find the format file `pdflatex.fmt'
Date: Thu, 22 Oct 2020 23:20:49 +0000
Message-ID: <101405.c714814322@nixpkgs.nixlore.dev>
In-Reply-To: <101405@nixpkgs.nixlore.dev>
References: <101405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101405#issuecomment-714814322
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz -p texlive.combined.scheme-minimal --pure --run "echo '\documentclass{article}' | pdflatex"
```

I suppose that it has to do with the fact that pdflatex symbolic link is present in `texlive.bin.core` whereas upstream "pdftex" package doesn't ship it. We could get rid of the symlink and let it be recreated based on formats present (in this case based on presence of `texlive.latexconfig`).
