From: "Mrogovp" <Mrogovp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang 32 bit with address sanitizer missing libclang_rt.lsan-i386.a
Date: Mon, 14 Nov 2022 16:17:28 +0000
Message-ID: <201199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201199
X-GitHub-Login: Mrogovp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
clang 10 for 32bit doesn't support address sanitizer.

### Steps To Reproduce
Steps to reproduce the behavior:
1. using pkgsi686Linux.clang_10 in shell.nix
2. clang a.c -m32 -fsanitize=leak in nix-shell
3. got error: /nix/store/4c4fy3hs558qm0ykif24f200d8mvcrkb-binutils-2.35.1/bin/ld: cannot find /nix/store/h4h6h98m32xcp18vcbd2mx5rfd34bmw1-clang-wrapper-10.0.1/resource-root/lib/linux/libclang_rt.lsan-i386.a: No such file or directory clang-10: error: linker command failed with exit code 1 (use -v to see invocation)

### Expected behavior
Build should work


### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102.1-microsoft-standard-WSL2, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(michael): `"nixpkgs"`
 - nixpkgs: `/home/michael/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201199
