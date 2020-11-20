From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generate transitive closure of dependencies in `texlive.combine`
Date: Fri, 20 Nov 2020 17:30:18 +0000
Message-ID: <104392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104392
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If one wants to use a minimal set of `texlive` packages one runs into the issue that the way `pkgs.nix` in https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/typesetting/tex/texlive is generated means that the user has to handle transitive dependencies themselves. 

It seems though that `tlmgr` is perfectly capable of creating a transitive dependency closure (see https://github.com/TeX-Live/texlive-source/blob/trunk/texk/texlive/linked_scripts/texlive/tlmgr.pl#L3669)

From what I found in a case study of the package `subfiles` which has as dependency the packages `import` and `verbatim`, there is no clear file where packages declare their dependencies, so I guess `tlmgr` does its job in an ad-hoc manner (e.g. it seems that `RequirePackage` calls seem a good heuristic for dependencies, though knowing tex, there are probably many others)

I just wanted to open an issue for this since it seems like something that the tex community would also benefit from, and I didn't find a ticket for this on any other bug tracker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104392
