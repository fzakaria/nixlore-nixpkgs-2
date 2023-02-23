From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gcc: fix libgccjit cross
Date: Thu, 23 Feb 2023 17:00:24 +0000
Message-ID: <217874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217874
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Before this commit, `pkgsCross.*.libgccjit` would fail to build for two reasons:

1. Apparently `--enable-lang=jit` requires `--enable-plugin`, but   the configury is unaware of this requirement.  The failure mode   is difficult to diagnose; the build fails with a compile error   due to `<dlfcn.h>` not being included.

2. libcCross and threadsCross were not being passed to libgccjit in   all-packages.nix.  These are boilerplate parameters that are   repeated several times in all-packages.nix, so at some point we   should probably make them default arguments of   gcc/${version}/default.nix.

This commit fixes the two problems above, respectively, by:

1. Adding an `assert` to check for the unsupported combination and   provide feedback at eval time.

2. Passing the missing parameters.

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (`pkgsCross.aarch64.libgccjit` on x86_64-linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217874
base-commit: b03ec6c15f5886ebf8ed69228266bd750f48faa9
