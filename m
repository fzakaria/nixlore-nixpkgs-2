From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_mcfgthreads_git_=E2=86=92_1.5-ga.2?=
Date: Sat, 20 May 2023 21:42:18 +0000
Message-ID: <233099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233099
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `pkgsCross.mingwW64.windows.mcfgthreads`, [default.nix](https://github.com/NixOS/nixpkgs/blob/49a1f4a0b4b656b5f810959f49d42026f51701e2/pkgs/os-specific/windows/mcfgthreads/default.nix)
- Latest released version: [1.5-ga.2](https://github.com/lhmouse/mcfgthread/releases/tag/v1.5-ga.2)
- Current version on the unstable channel: git (commit from 2021)
- Current version on the stable/release channel: git, same as unstable
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The upstream repository is a bit strange. Our current source commit is [found](https://github.com/lhmouse/mcfgthread/commit/c446cf4fcdc262fc899a188a4bb7136284c34222) but does not belong to any branch. Cloning and inspecting the repo, it looks like the upstream rewrote the entire history (including the root commit) in April 2022. Some files that we delete in `postUnpack` don't exist any more. Simply bumping the version and hash of the source and cleanup `postUnpack` makes the new package build, but then mingw doesn't build any more (header file not found and indeed the file doesn't exist any more).

The package `pname` is mcfgthread**s** (plural) while the upstream repository and the built DLL is mcfgthread (singular).

The update script to download the patches for GCC from another repo does not work either:
https://github.com/NixOS/nixpkgs/blob/49a1f4a0b4b656b5f810959f49d42026f51701e2/pkgs/development/compilers/gcc/update-mcfgthread-patches.sh

It appears as if the patches are now in branch [master_gcc-10](https://github.com/lhmouse/MINGW-packages-dev/tree/master_gcc-10). But these are identical to the ones we already have (dated 2018), which don't work with the updated mcfgthread.

I tried to update the pkg myself, but it became too complex for me due to all the issues described above.

**Notify maintainers**

The package has no maintainer (in fact, no `meta` at all).

@Ericson2314 (last committer to the package)

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233099
