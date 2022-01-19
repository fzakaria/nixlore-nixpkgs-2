From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-updates: ld.gold error with unreadable /lib on aarch64-linux aka nix-on-droid
Date: Wed, 19 Jan 2022 21:13:44 +0000
Message-ID: <155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155722
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Linking of sample project fails:
>Preprocessing executable 'main' for test-0.0.0..
Building executable 'main' for test-0.0.0..
Linking /data/data/com.termux.nix/files/home/easy-hls-nix/test/dist-newstyle/build/aarch64-linux/ghc-8.10.7/test-0.0.0/x/main/build/main/main ...
/nix/store/l59232a9b5dlip8yi3swyx7km3s35hzj-binutils-2.35.2/bin/ld.gold: error: /lib: can not read directory: Permission denied
collect2: error: ld returned 1 exit status
 `cc' failed in phase `Linker'. (Exit code: 1)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build https://github.com/573/aarch64-linux-ld-issue155722-reproduce on master using `nix-build` or `cabal build`, in fact github-actions do that

### Expected behavior
Sample project builds.
The linker should be called with a fallback instead of `/lib` when `/lib` exists but is not readable.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Similar issue https://github.com/nmattia/niv/issues/332.
https://github.com/t184256/nix-on-droid/, the system on which this error occurs has no read permissions on `/lib`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-linux"`
- host os: `Linux 4.4.111-21427293`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.15`
- channels(nix-on-droid): `"nix-on-droid-21.05, nixpkgs-21.05.2796.110a2c9ebbf"`
- nixpkgs: `/nix/store/h7lizyjgzjmpj4pc18jxib40s0p8lns5-e49c2d09f8dbf84c6692baef7951518ed398e0e6.tar.gz`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155722
