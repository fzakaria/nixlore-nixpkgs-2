From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vtk: clean up / reduce code repetition
Date: Sat, 26 Dec 2020 10:38:06 +0000
Message-ID: <107617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107617
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This refactors the vtk expressions to use a generic base expression,
which is used for all 3 versions.

vtk 7.x no longer uses gcc 8, since the quirk of it not building with
gcc 9 seems to have been fixed.

This also makes the python bindings available for all 3 versions, and
fixes building them for vtk 8 by adding a patch.

cc @tfmoraes @knedlsepp I've listed you as maintainers for all 3 versions, hope that's alright — if not we can of course change that back. I've also added myself.

###### Things done

- [x] Built all combinations of (pkgs, python3Packages, python2Packages).(vtk_7, vtk_8, vtk_9)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107617
base-commit: 75d69a0a27ee9262805e6a7a605f00e654b75a28
