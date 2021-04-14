From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libselinux does not build with pkgsMusl
Date: Wed, 14 Apr 2021 22:07:54 +0000
Message-ID: <119471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119471
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pkgsMusl.libselinux does not build because of:
```
builder for '/nix/store/bw1k61ngsnhqa9lz2rvrk0y05rka0pkf-libselinux-3.0.drv' failed with exit code 2; last 10 log lines:
  procattr.c:38:14: error: static declaration of ‘gettid’ follows non-static declaration
     38 | static pid_t gettid(void)
        |              ^~~~~~
  In file included from procattr.c:2:
  /nix/store/k515dcqzlwncg8flh97l9dq3vwxn7jvl-musl-1.2.2-dev/include/unistd.h:194:7: note: previous declaration of ‘gettid’ was here
    194 | pid_t gettid(void);
        |       ^~~~~~
  make[1]: *** [Makefile:158: procattr.o] Error 1
  make[1]: Leaving directory '/build/libselinux-3.0/src'
  make: *** [Makefile:44: all] Error 1
[0 built (1 failed)]
error: build of '/nix/store/bw1k61ngsnhqa9lz2rvrk0y05rka0pkf-libselinux-3.0.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix repl`
2. `:l https://github.com/NixOS/nixpkgs/archive/6802c2e2ce9ef37976a306ada908e121409093ad.tar.gz`
2. `:b pkgsMusl.libselinux`

**Expected behavior**
The library is built

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@Phreedom

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3777.ad7604ddbd9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(kpg): `""`
 - channels(root): `"nixos-20.09.3777.ad7604ddbd9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119471
