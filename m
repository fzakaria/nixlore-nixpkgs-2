From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cadquery: 2.0 -> 2.0.1
Date: Fri, 27 Nov 2020 10:27:33 +0000
Message-ID: <105131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105131
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: python37Packages.cadquery

current version: 2.0
desired version: 2.0.1

###### Notify maintainers

maintainers: @costrouc  @marcus7070

###### Note for maintainers
- simply updating the `src` field leads to an import error - missing package [`OCP`](https://github.com/CadQuery/OCP).
- looking at the ArchLinux AUR PKGBUILDS ([1](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-cadquery) [2](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-ocp)), the `pythonocc-core-cadquery` dependency is dropped and `python-ocp` [takes it place](https://github.com/CadQuery/cadquery/commit/98fa16a0fd3ba0a324eb10518fe3491134a10097#diff-038525cf3a6b6ddf3f5a41df557deefda198a8fbec296fb62a65951cbcd7893b). It seems that `python-ocp` also requires a fork of pywrap, which is maintained [here](https://github.com/CadQuery/pywrap). These two are above my Nix skill level at the moment, so I stopped experimenting at this point.
- python-ocp versions track opencascade releases. The latest version is 4.5-RC1. I can confirm that version 4.4-RC2 works on ArchLinux, but it seems that `cadquery` may not have compatibility with opencascade 4.5 and python-ocp 4.5 yet.
- Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105131
