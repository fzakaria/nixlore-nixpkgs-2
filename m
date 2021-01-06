From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Wed, 06 Jan 2021 19:23:02 +0000
Message-ID: <107721.c755553466@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-755553466
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShrykeWindgrace Let's make sure that we are trying the same thing. Here is how I try to reproduce your issue:
```nix
with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c4c899d3ef1ed21ad62481e715abda491a83ad96.tar.gz") {};
  
texlive.combine { inherit (texlive) scheme-basic latexmk cm-super; }
```
Then run "nix-build" on this nix file.

Could you try this on WSL? I assume it should give the same derivation hashes on Linux and WSL.
