From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtbase: use more than one core to build `qmake`
Date: Sun, 10 Apr 2022 02:22:39 +0000
Message-ID: <168086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The qtbase package's `configurePhase` builds the `qmake` tool.  In the current nixpkgs expression it does this single-threadedly, by invoking `make` without a `-j` flag.

Let's thread `NIX_BUILD_CORES` through to `./configure`'s invocation of `make` via the `MAKEFLAGS` variable.

On high-core-count machines the build of `qtbase` is *much* faster with this commit.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux (done)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [X] powerpc64el-linux (done)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168086
base-commit: 4b80acb94c8a5d34cb4b450e1679f885699a6c6e
