From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Mon, 10 Jan 2022 17:13:24 +0000
Message-ID: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While building an Image for armv7l-linux, a `bison`-derivation fails it's test suite:
```
bison> ## --------------------------- ##
bison> ## GNU Bison 3.8.2 test suite. ##
bison> ## --------------------------- ##
[...]
bison>   2: Invalid number of arguments                     FAILED (input.at:29)
[...]
bison>  64: Deprecated directives                           FAILED (input.at:3031)
[...]
bison> 314: Invalid uses of %empty                          FAILED (actions.at:192)
[...]
bison> ## ------------- ##
bison> ## Test results. ##
bison> ## ------------- ##
bison> ERROR: 696 tests were run,
bison> 3 failed unexpectedly.
bison> 80 tests were skipped.
```
It's not `pkgs.bison`, but an earlier (bootstrap?) `bison`-derivation:
```
$ nix build -L --no-link nixpkgs/3f4e74e04cfe645c10d3423fa3e642491f16982a#legacyPackages.armv7l-linux.bison
[...]
error: builder for '/nix/store/wnr2b4sxb1k4h1g8cg94fh27652bqq9k-bison-3.8.2.drv' failed with exit code 2;
       last 10 log lines:
       >    To: <bug-bison@gnu.org>
       >    Subject: [GNU Bison 3.8.2] testsuite: 2 64 314 failed
       >
       > You may investigate any problem if you feel able to do so, in which
       > case the test suite provides a good starting point.  Its output may
       > be found below `tests/testsuite.dir'.
       >
       > make[1]: *** [Makefile:13927: installcheck-local] Error 1
       > make[1]: Leaving directory '/build/bison-3.8.2'
       > make: *** [Makefile:10377: installcheck-recursive] Error 1
       For full logs, run 'nix log /nix/store/wnr2b4sxb1k4h1g8cg94fh27652bqq9k-bison-3.8.2.drv'.
error: 1 dependencies of derivation '/nix/store/v2l8w9552acwx0a2gdcsnwnqbgcrm2h6-bash-5.1-p8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1a01vynszdhyvpzrf99l0af7z309awgr-binutils-2.35.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7rq4jvx4j6v7h2nqra8ccfwfqm5hdjg4-binutils-2.35.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlv3c1jzrzix31wnd15dxwa6axr2xpli-glibc-2.33-56.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hv9rp4hcbm911r94kj3zppqzbhmyh2g-bison-3.8.2.drv' failed to build
```
The failure was introduced by https://github.com/NixOS/nixpkgs/pull/141210

I have tried to build from multiple nixpkgs revs:
- https://github.com/NixOS/nixpkgs/commit/d660d5c5b882c8302907735c735f5f1f2da047c2 before the PR, builds successfully
- https://github.com/NixOS/nixpkgs/commit/3f4e74e04cfe645c10d3423fa3e642491f16982a the merged PR, broken
- some commits up to https://github.com/NixOS/nixpkgs/commit/4bedea7ed1d8d0d1ad4b92fcb09790c2b9a8a27a (recent master), still broken

### Steps To Reproduce

I'm building with qemu binfmt, without any cache:
`boot.binfmt.emulatedSystems = [ "armv7l-linux" ];`

Bash directly depends on the broken bison:
`nix build -L nixpkgs#legacyPackages.armv7l-linux.bash`

### Notify maintainers
@trofi

I'm not sure who else should be tagged — this would be relevant for any `armv7l-linux`-maintainer.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `cb372c3b8880e504b06946e8fb2ca9777c685505`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154308
