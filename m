From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Tue, 23 May 2023 21:58:50 +0000
Message-ID: <119362.c1560181266@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-1560181266
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit breaks `tlType == "doc"` packages. If this is intentional, it should be mentioned in 23.05 release notes and [the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-language-texlive-user-guide) should be updated.

Specifically, I mean that the following commands printed `OK` before this PR but now, `ERROR` is printed.
```sh
nix-build --expr 'with import ./. {}; 
(texlive.combine { 
   inherit (texlive) scheme-basic; 
   pkgFilter = (pkg: pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "core" || pkg.tlType == "doc");
})'
[ -e result/share/texmf/doc/latex/hyperref/hyperref.pdf ] && echo OK || echo ERROR
```
These commands should be run from the root of `nixpkgs` directory. The difference from the default configuration is addition of `pkg.tlType == "doc"` to `pkgFilter`.
