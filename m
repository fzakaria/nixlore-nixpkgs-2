From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hoogleWithPackages, ghcWithHoogle: support cross
Date: Wed, 14 Jun 2023 12:17:11 +0000
Message-ID: <237741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237741
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, `hoogleWithPackages` (and `ghcWithHoogle`) would take `hoogle` from the same `haskellPackages` as the packages to be included in the database. This effectively means that none of the two use cases of `hoogleWithPackages` in a cross context can be fulfilled:

1. Cross-compiling a `hoogleWithPackages` that runs on the host platform and includes documentation about packages for the host platform.
2. Creating a `hoogleWithPackages` that runs on the build platform and includes documentation about packages for the host platform.

This problem would probably be easiest to solve in a clean manner if `haskellPackages` gained its own kind of `targetPackages`.

An additional question is: Which of these use cases should `ghcWithHoogle` imply? Probably the second one, as it is intended as an development environment. This would create an asymmetry to `hoogleWithPackages`, though.

Relevant PRs:

* #230149 revealed this issue, since `hoogleWithPackages` (in `ghcWithHoogle`) would suddenly be from `buildHaskellPackages` causing all sorts of problems.
* #237712 basically restores the behavior before #230149 for the native case of `ghcWithHoogle`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237741
