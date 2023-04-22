From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rust/cargo.nix: fix `pkgsCross.*.cargo` again
Date: Sat, 22 Apr 2023 20:56:42 +0000
Message-ID: <227683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Cross-compilation of `cargo` has regressed due to two issues:

- Since #223320 builds fail because `cargo-auditable` does not cross compile.  This PR fixes the regression by keeping the previous `audit=false` default on cross builds until someone fixes `cargo-auditable`.

- Recently our `cargo.nix` forgot how to locate the `buildPlatform`'s `libz.so`.  In order to remind it, this PR sets `HOST_PKG_CONFIG_PATH` for cross-compiled builds.

After this PR, `pkgsCross.aarch64-multiplatform.cargo` should build again.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (cross from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Not much point in auditing things that can't be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227683
base-commit: 41f44bc0a7bdfce9135512a087fbad3af3f94b48
