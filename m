From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Wed, 17 Aug 2022 08:39:30 +0000
Message-ID: <187068.c1217691528@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1217691528
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
❯ nixpkgs-review pr 187068    
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/187068/head:refs/nixpkgs-review/1
remote: Enumerating objects: 34, done.
remote: Counting objects: 100% (28/28), done.
remote: Compressing objects: 100% (12/12), done.
remote: Total 34 (delta 22), reused 16 (delta 16), pack-reused 6
Unpacking objects: 100% (34/34), 21.86 KiB | 573.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   ace5332dcb78..cd8bbdd4fdb1  master                -> refs/nixpkgs-review/0
   e208a4002cbb..c1cba9dc19b2  refs/pull/187068/head -> refs/nixpkgs-review/1
$ git worktree add /home/julian/.cache/nixpkgs-review/pr-187068-2/nixpkgs cd8bbdd4fdb15f7758fd3c8df531e9d42bee239d
Preparing worktree (detached HEAD cd8bbdd4fdb1)
Updating files: 100% (31437/31437), done.
HEAD is now at cd8bbdd4fdb1 Merge pull request #187036 from r-ryantm/auto-update/symfony-cli
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/pr-187068-2/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff c1cba9dc19b2cf1f475a472aa389712dedd1ae9b
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/pr-187068-2/nixpkgs -qaP --xml --out-path --show-trace --meta
7 packages updated:
coreboot-toolchain-aarch64 coreboot-toolchain-arm coreboot-toolchain-i386 coreboot-toolchain-nds32le coreboot-toolchain-ppc64 coreboot-toolchain-riscv coreboot-toolchain-x64

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/julian/.cache/nixpkgs-review/pr-187068-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/187068

7 packages built:
coreboot-toolchain.aarch64 coreboot-toolchain.arm coreboot-toolchain.i386 coreboot-toolchain.nds32le coreboot-toolchain.ppc64 coreboot-toolchain.riscv coreboot-toolchain.x64

$ /nix/store/d98zwyxdbxldn15ccrims9z0jdknhydf-nix-2.10.3/bin/nix-shell /home/julian/.cache/nixpkgs-review/pr-187068-2/shell.nix

```
