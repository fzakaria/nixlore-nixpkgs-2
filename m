From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Thu, 22 Apr 2021 02:58:16 +0000
Message-ID: <118757.c824501610@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-824501610
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following seems to work around the `texlive-bin-${bin.texliveYear}-doc` (`bin.core.doc`) collisions well enough:
```nix
let tl = pkgs.texlive; in (tl.combine ({
  pkgFilter = p: p.tlType == "run" || p.tlType == "bin" || p.tlType == "doc" || p.pname == "core";
} // { inherit (tl)
  scheme-medium
; })).override (super: {
  paths = let
    pathsSuper = super.paths or [ ];
    inherit (builtins) match storeDir;
    inherit (lib) isStorePath partition removePrefix substring;
    removeStoreAndHashPrefix = p: substring 34 (-1) (removePrefix storeDir p);
    isTlBinDoc = p: isStorePath p && match "texlive-bin-[0-9]{4}-doc(/.*)?" (removeStoreAndHashPrefix p) != null;
    rightThenWrong = { right, wrong, ... }: right ++ wrong;
  in rightThenWrong (partition isTlBinDoc pathsSuper);
  ignoreCollisions = true;
})
```
(Documentation for binaries may conflict with preferred documentation from Nixpkgs's TeX Live `bin`.)

However, even with that `texlive-combined`, `texdoc` still fails due to lack of `texlive.tlpdb`:
```
$ nix-shell --pure --run 'texdoc --debug texdoc'
texdoc debug-version: /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/scripts/texdoc/texdoclib.tlu v3.3
texdoc debug-config: Setting "debug_list=all" from command line option "--debug".
texdoc debug-config: Setting "viewer_txt=less -RF" from environment variable "PAGER".
texdoc debug-config: Setting "suffix_list=doc, -doc, _doc, .doc, /doc, manual, /manual, -manual, userguide, /user_guide, -guide, -user, -man, notes, -info, ref" in file "/nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/texdoc/texdoc.cnf" on line 94.
texdoc debug-config: Setting "lastfile_switch=true" in file "/nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/texdoc/texdoc.cnf" on line 561.
texdoc debug-config: Setting "lang=en" from operating system locale.
texdoc debug-config: Setting "ext_list=pdf, htm, html, txt, dat, md, ps, dvi, " from built-in defaults.
texdoc debug-config: Setting "machine_switch=false" from built-in defaults.
texdoc debug-config: Setting "interact_switch=true" from built-in defaults.
texdoc debug-config: Setting "basename_list=readme, 00readme" from built-in defaults.
texdoc debug-config: Setting "badbasename_list=readme, 00readme" from built-in defaults.
texdoc debug-config: Setting "max_lines=20" from built-in defaults.
texdoc debug-config: Setting "verbosity_level=2" from built-in defaults.
texdoc debug-config: Setting "mode=view" from built-in defaults.
texdoc debug-config: Setting "fuzzy_level=3" from built-in defaults.
texdoc debug-config: Setting "badext_list=txt, dat, " from built-in defaults.
texdoc debug-config: Setting "zipext_list=" from built-in defaults.
texdoc debug-config: Setting "rm_file=rm -f" from built-in defaults.
texdoc debug-config: Setting "rm_dir=rmdir" from built-in defaults.
texdoc debug-files: Configuration file(s):
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-config/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-config/texdoc/texdoc.cnf
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-config/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-var/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-var/texdoc/texdoc.cnf
texdoc debug-files: not found   /home/bb010g/.texlive2021/texmf-var/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /home/bb010g/texmf/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /home/bb010g/texmf/texdoc/texdoc.cnf
texdoc debug-files: not found   /home/bb010g/texmf/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-local/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-local/texdoc/texdoc.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-local/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-config/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-config/texdoc/texdoc.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-config/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-var/texdoc/texdoc-bin.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-var/texdoc/texdoc.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-var/texdoc/texdoc-dist.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/texdoc/texdoc-bin.cnf
texdoc debug-files: active      /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/texdoc/texdoc.cnf
texdoc debug-files: not found   /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/texdoc/texdoc-dist.cnf
texdoc debug-texdocs: texdocs[7] = /home/bb010g/.texlive2021/texmf-config/doc (index_mandatory=false, recursion_allowed=true)
texdoc debug-texdocs: texdocs[6] = /home/bb010g/.texlive2021/texmf-var/doc (index_mandatory=false, recursion_allowed=true)
texdoc debug-texdocs: texdocs[5] = /home/bb010g/texmf/doc (index_mandatory=false, recursion_allowed=true)
texdoc debug-texdocs: texdocs[4] = /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-local/doc (index_mandatory=true, recursion_allowed=true)
texdoc debug-texdocs: texdocs[3] = /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-config/doc (index_mandatory=true, recursion_allowed=true)
texdoc debug-texdocs: texdocs[2] = /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf-var/doc (index_mandatory=true, recursion_allowed=true)
texdoc debug-texdocs: texdocs[1] = /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf/doc (index_mandatory=true, recursion_allowed=true)
texdoc debug-texdocs: texdocs[1] using index: /nix/store/5qcy1xdb40bx1fs1dlp25i2phmg0swwv-texlive-combined-2020/share/texmf (shift=doc/)
texdoc debug-tlpdb: Using shipped tlpdb data.
texdoc error: No texlive.tlpdb nor shipped tlpdb data found.
```
Texdoc stopped shipping its own fallback TLPDB information with v3.0: https://github.com/TeX-Live/texdoc/issues/20 . Gentoo has a related bug ( https://bugs.gentoo.org/687592 ) and patch ( https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=3c1eca3b76170d18bb229dd35ec34c256b3faa51 ) where it began packaging its own `texlive-tlpdb-${year}.tar.xz`, containing the sole file `texlive.tlpdb`. I don't know where that particular file is from or how it is created. It looks approximately equivalent to <https://mirror.ctan.org/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz>.

We could replicate that approach, as that file is used to generate `pkgs.nix`:

https://github.com/NixOS/nixpkgs/blob/e019872af81e4013fd518fcacfba74b1de21a50e/pkgs/tools/typesetting/tex/texlive/UPGRADING.md#L34-L44

Alternatively, Nixpkgs should be able to provide an appropriate TLPDB file when combining.
