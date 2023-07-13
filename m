From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: we need a `pkgsCross` smoke test
Date: Thu, 13 Jul 2023 18:51:33 +0000
Message-ID: <243320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until recently, nixpkgs' cross-compilation infrastructure was considered a sort of exotic/best-effort thing, without much CI or testing until things got to Hydra.  That's no longer the case, and we are starting to depend on `pkgsCross` for increasingly important stuff.

We need a package-sized (i.e. not needing `hydra-eval-jobs`) build that people can run when refactoring our cross-compilation infrastructure.

When I wrote https://github.com/NixOS/nixpkgs/pull/238154 I tested it thouroughly on all the `targetPlatform`s I encounter on a regular basis, but since I don't use LLVM much or Windows at all I neglected to try `pkgsLLVM` and `pkgsCross.<various-windows-flavors>`.  [That's not cool](https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1633752094).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243320
