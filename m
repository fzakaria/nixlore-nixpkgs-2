From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Wed, 27 Oct 2021 07:17:39 +0000
Message-ID: <115406.c952610803@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-952610803
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #143060 enables argv[0] preservation in binfmt and fixes all the argv[0]-related test failures in coreutils, however the full test suite still doesn't pass (see linked logs).

Almost forget it. I always have my patch #118926 applied. Besides the `argv[0]` issue, some other failures are:
1. `rm/rm-readdir-fail.sh`, `misc/csplit-io-err.sh`
  `LD_PRELOAD` is set. libc tries to preload the riscv64 `.so` when executing the intermediate shell script and QEMU, resulting two lines of `ERROR: ld.so: object '...' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.`.
2. `misc/date.pl`, `misc/sort-debug-warn.sh`
  `LC_ALL` is set. It cause the intermediate shell script to raise
  `warning: setlocale: LC_ALL: cannot change locale`.
3. `ls/removed-directory.sh`
  It tries to execute a binary in non-existing CWD, causing the intermediate shell script to raise
  `shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory`.

(1), (2) and (3) are all related to [the intermediate shell script](https://github.com/NixOS/nixpkgs/blob/bf227785854c9fd4a14c20db12dd6d3ebaf02981/nixos/modules/system/boot/binfmt.nix#L25-L28). We can fix them by,
1. Use a static compiled C binary to forward arguments, replacing the shell script. So environment variables and CWD doesn't affect us.
2. Unset `LD_*` and pass `-E LD_*=value` to set environments only for target ELF, not for QEMU itself.

@zhaofengli Are you interested in implementing this? I think we could enhance #143060 to fix all of these.
