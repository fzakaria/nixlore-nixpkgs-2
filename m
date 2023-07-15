From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Sat, 15 Jul 2023 13:01:42 +0000
Message-ID: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When cross compiling some packages I noticed they had some unexpected dependencies like linux kernel headers. Tracked this down to `libgcc_s.so.1` which has references to the `dev` output of `glibc`. Looks like it needs to be stripped.

### Steps To Reproduce
Steps to reproduce the behavior (on `x86_64-linux`):
```console
$ nixpkgs=nixpkgs/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7
$ pkg=pkgsCross.armv7l-hf-multiplatform.stdenv.cc.cc

$ nix build "$nixpkgs#$pkg"
$ libgcc="$(nix eval --raw "$nixpkgs#$pkg.libgcc.outPath")"
$ libgcc_s="$libgcc/lib/libgcc_s.so.1"

$ file "$libgcc_s"
/nix/store/kgd4n1y4yf1xni5kfdfcp6qx4wc5n3f4-armv7l-unknown-linux-gnueabihf-stage-final-gcc-12.3.0-libgcc/lib/libgcc_s.so.1: ELF 32-bit LSB shared object, ARM, EABI5 version 1 (SYSV), dynamically linked, with debug_info, not stripped

$ strings "$libgcc_s" | grep nix
/nix/store/qq4xas5iyvvcrvd6r9h3727hw9cfzk2b-glibc-armv7l-unknown-linux-gnueabihf-2.37-8-dev/include
...

$ objdump -sj .debug_line "$libgcc_s" | grep nix
...
 01a10 63002f6e 69782f73 746f7265 2f717134  c./nix/store/qq4
...
```
### Expected behavior
The library should be stripped. This used to be the case, but changed in one of these commits: 63305d00d32e8c743e36155a7d8cd544dc676d5b, 443dfc4b05360794aa0304459177557107274559, 2affd455a40a28825f356307ce5bd8fa2f202217

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@amjoseph-nixpkgs

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `not found`
```
(I think I haven't configured my environment properly, had to pass `-I` to `nix-shell`. My nixpkgs commit is currently 63305d00d32e8c743e36155a7d8cd544dc676d5b although as above this bug is still present in master.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243642
