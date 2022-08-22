From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Mon, 22 Aug 2022 06:52:10 +0000
Message-ID: <187068.c1221926039@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1221926039
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger I've dropped the GCC/GNAT 12 update from this PR. I think it would still be worthwhile to be able to flip Ada support off for people that don't need it. I can flip the default of the `withAda` flag to true to not create surprises for existing users. What do you say?

I've rebased this PR, all the coreboot-toolchain derivations are still building:

<pre>

❯ nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 180, done.
remote: Counting objects: 100% (126/126), done.
remote: Compressing objects: 100% (53/53), done.
remote: Total 60 (delta 44), reused 11 (delta 2), pack-reused 0
Unpacking objects: 100% (60/60), 8.69 KiB | 387.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   28f5a2f2ebe..3baa20d2efc  master     -> refs/nixpkgs-review/0
$ git worktree add /home/julian/.cache/nixpkgs-review/rev-2a538792939fb972376b99e26f6379b5d6afb042/nixpkgs 3baa20d2efc6af680d08528cab072baa5ec325e3
Preparing worktree (detached HEAD 3baa20d2efc)
Updating files: 100% (31543/31543), done.
HEAD is now at 3baa20d2efc Merge pull request #183628 from r-ryantm/auto-update/flex-ncat
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/rev-2a538792939fb972376b99e26f6379b5d6afb042/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 2a538792939fb972376b99e26f6379b5d6afb042
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/rev-2a538792939fb972376b99e26f6379b5d6afb042/nixpkgs -qaP --xml --out-path --show-trace --meta
7 packages updated:
coreboot-toolchain-aarch64 coreboot-toolchain-arm coreboot-toolchain-i386 coreboot-toolchain-nds32le coreboot-toolchain-ppc64 coreboot-toolchain-riscv coreboot-toolchain-x64

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/julian/.cache/nixpkgs-review/rev-2a538792939fb972376b99e26f6379b5d6afb042/build.nix
[6/1/8 built, 0.0 MiB DL] building coreboot-toolchain-ppc64-4.16 on ssh://root@eu.nixbuild.net: Building BINUTILS v2.37
7 packages built:
coreboot-toolchain.aarch64 coreboot-toolchain.arm coreboot-toolchain.i386 coreboot-toolchain.nds32le coreboot-toolchain.ppc64 coreboot-toolchain.riscv coreboot-toolchain.x64

</pre>
