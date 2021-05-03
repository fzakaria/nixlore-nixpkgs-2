From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 03 May 2021 00:07:24 +0000
Message-ID: <121546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/88048

---

This PR is ready to be merged!

---

Thanks to [Firebird maintainers](https://github.com/FirebirdSQL/firebird/issues/6784) and to @jnetod for his critical contribution on debugging the tricky ICU issue.

* All 3 current versions of Firebird (2.5.9, 3.0.7, 4.0.0-rc1) builds for x86_64 successfully now.
* I have not tested Firebird. I'm not providing tests [yet?]. My goal here was to solve the critical points to fix this package for x86_64 at least. (But feel free to suggest test implementations for it.)
  * aarch64-linux: Firebird 4 works. Firebird 2.5 / 3 is broken. Won't fix for now so I've limited platform to x86_64 only.
* Release of Firebird 4.0 is expected to happen soon (but don't know when), rc1 for now is fine. I'll upgrade the package when released.
* Is relevant to have all 3 Firebird versions because there are breaking changes between them, most existing software for Firebird is legacy and tied to a specific version.
* This package could benefit from polishing and tests. Contributions are welcomed. Useful reference: [firebird-superserver AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=firebird-superserver)
* I have removed Super server version to avoid duplication of packages for hydra. Someone wanting Super server can use: `firebird.override { superServer = true; };`

---

Unsolved issues that are pending solution:
* Firebird 3 for aarch64
* Firebird 2.5 embedded ICU (3.0)

This should not stop this PR from being merged. A new PR can be made if the solution is found.

---

This PR is ready to be merged!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121546
base-commit: c58b97674b12d238d9d21e8ab9ee9d7a6b81ae8f
