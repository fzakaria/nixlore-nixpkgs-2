From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Mon, 15 Mar 2021 13:47:38 +0000
Message-ID: <107721.c799433350@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-799433350
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShrykeWindgrace 
Perhaps, try building with `NIX_DEBUG` and see how output of a bad build compares to a one of a successful
```
with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/e716ddfac4be879ffbae75c3914a538dd5d4d12e.tar.gz") {};
  
(texlive.combine { inherit (texlive) scheme-basic latexmk cm-super; }).overrideAttrs (_: { NIX_DEBUG=6; })
```
