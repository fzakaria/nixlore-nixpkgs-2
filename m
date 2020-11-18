From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Wed, 18 Nov 2020 22:21:18 +0000
Message-ID: <104185.c729994048@nixpkgs.nixlore.dev>
In-Reply-To: <104185@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#issuecomment-729994048
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it reacts to the presence of the aux file and LaTeX seems to generate it even if TOC is not possible.
```nix
with (import (builtins.fetchGit {
  url = "https://github.com/NixOS/nixpkgs";
  rev = "f2e4de720d80775eb198b252f0f31af6cbcce99e";
}) {});

runCommand "latexmk-test" {
  nativeBuildInputs = with texlive; [ (combine { inherit scheme-small latexmk; }) ];
  file = builtins.toFile "doc.tex" ''
    \documentclass{minimal}
    \begin{document}
    test
    \end{document}
  '';
} ''
  cp "$file" doc.tex
  latexmk -pdf -verbose doc.tex
  mkdir "$out"
  mv * "$out"/
''
```
