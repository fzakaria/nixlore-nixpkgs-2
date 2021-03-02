From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm_11: build from git
Date: Tue, 02 Mar 2021 11:03:13 +0000
Message-ID: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvm` is currenly built from individual tarballs instead of upstream monorepo

The flaws of this approach are:

1. there are boilerplate to reconstruct fragments of git monorepo in every subproject's .nix file. For example https://github.com/NixOS/nixpkgs/blob/9ddb9c0021ede97e981c3dee2250bbd1abc50c6f/pkgs/development/compilers/llvm/11/clang/default.nix#L14-L20
2. there are difficulties with cherry-picking upstream patches because directory structure is altered, so nixpkgs has to host .patch-files instead of using `fetchpatch` from upstream git repo: https://github.com/NixOS/nixpkgs/tree/9ddb9c0021ede97e981c3dee2250bbd1abc50c6f/pkgs/development/compilers/llvm/11
3. it is not possible to use bleeding edge features which are already on git's `master` but not yet in the latest tarballed release. `chromiumDev` often needs them. With git repo, `llvm_11.override{src = ...}` would work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114828
