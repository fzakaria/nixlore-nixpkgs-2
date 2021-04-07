From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combine: the man pages of some binary packages are not linked
Date: Wed, 07 Apr 2021 18:03:23 +0000
Message-ID: <118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118745
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The man pages of some texlive binaries do not make it to the final combined output, for example `dvipng` and `dvisvgm`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `texlive.combined.scheme-full`.
2. Run `man dvisvgm`.

**Expected behavior**
The man page of `dvisvgm` should open.

**Additional context**
If I follow the code correctly, [combine.nix](https://github.com/NixOS/nixpkgs/blob/d1183f3dc44b9ee5134fcbcd45555c48aa678e93/pkgs/tools/typesetting/tex/texlive/combine.nix#L62) ignores the content of the packages with `tlType = "bin"` except for the `bin/` folder, so that's where the problem is.

**Notify maintainers**

@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118745
