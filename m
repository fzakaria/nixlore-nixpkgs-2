From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Mon, 21 Feb 2022 05:23:11 +0000
Message-ID: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds support for cross-compiling boost to a mips64el hostPlatform.

###### Motivation for this change

This is needed in order to bootstrap nixpkgs on a mips64el hostPlatform -- if the initial mips64el `nix` binary is to be built using nixpkgs, it needs to be cross-compiled from some other platform.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] mips64el-linux (cross from x86_64-linux)
  - [x] aarch64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161162
base-commit: 1bfe5c3a23df39bc42ed32c8c4e3bdc62342d36a
