From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 20:01:23 +0000
Message-ID: <258614.c1751342875@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751342875
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] Static LLVM binary (I don't remember if we support it)

This builds for me via `nix build nixpkgs#pkgsLLVM.pkgsStatic.clang_16.cc` the staging branch via at the moment, it requires https://nixpk.gs/pr-tracker.html?pr=253160 (https://github.com/NixOS/nixpkgs/pull/253160) to work around cmake which hasn't made it into master yet, and indeed this PR fails for me building `time nix build .#pkgsStatic.llvmPackages_17.clang.cc ` with `No valid ELF RPATH or RUNPATH entry exists in the file` so won't work until that one makes it into master.

- [x] @RossComputerGuy I note that a few top level definitions need adding to all-packages.nix: https://github.com/NixOS/nixpkgs/blob/67ed3b384e45802cc1760a45a3ea287f685b2b29/pkgs/top-level/all-packages.nix#L15606 (e.g. clang_17, lld_17, and possibly others?).
