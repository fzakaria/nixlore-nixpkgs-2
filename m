From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang uses incorrect target triple when building IR/bitcode
Date: Fri, 06 Oct 2023 14:07:27 +0000
Message-ID: <259386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259386
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I add the `--target=` flag to Clang, this flag is respected when building object files, but it is not respected when building IR or bitcode files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `touch test.c`
2. `nix-shell -p llvmPackages_16.clang` (I'm running Nix on top of Arch Linux ARM)
3. `clang --target=armv6-unknown-linux-gnueabihf -c -emit-llvm -S -o out.ll test.c`
4. `grep "target triple" out.ll`

The output is the following:
```
$ grep "target triple" out.ll
target triple = "armv8a-unknown-linux-gnueabihf"
```
This is a weird combination of the host target triple (aarch64-unknown-linux-gnu) and the correct target triple (armv6-unknown-linux-gnueabihf).

### Expected behavior

The target triple in the output should be `armv6-unknown-linux-gnueabihf`.

### Additional context
A correct target triple is needed for TinyGo to work.

### Notify maintainers

@dtzWill @Ericson2314  @lovek323  @primeos @RaitoBezarius @rrbutani @sternenseemann

### Metadata
```console
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.5.0-asahi-3-1-edge-ARCH, Arch Linux ARM, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259386
