From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: ghostscript dependencies missing for at least 5 packages
Date: Mon, 31 May 2021 11:14:56 +0000
Message-ID: <125068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125068
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I reckon there are at least six packages depending on ghostscript in texlive (`ltximg`, `thumbpdf`, `pst2pdf`, `pkfix-helper`, `epstopdf`, `pdfcrop`). I found them by grepping `gscmd` in the `texmf/scripts` directory so the list may be incomplete.

As of now, only `pdfcrop` has some special handling in `texlive.combine`.

The same should be done for the others. While we are at it, can we use wrappers to handle the ghostscript dependency, instead of the [current mechanism](https://github.com/NixOS/nixpkgs/blob/58240d3c2177ec082640073f8dcfca5f299e0a70/pkgs/tools/typesetting/tex/texlive/combine.nix#L22-L23) which causes a conflict with ghostscript?

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell --pure -p 'texlive.combine { inherit (texlive) scheme-minimal epstopdf; }'`
2. Run `epstopdf` on a file: get `!!! Error: Cannot open Ghostscript for piped input:`.

**Expected behavior**
`epstopdf` should find `gs` somewhere.

**Notify maintainers**
@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125068
