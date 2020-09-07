From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils 8.31 tests don't pass on AArch64 musl build
Date: Mon, 07 Sep 2020 11:52:29 +0000
Message-ID: <97351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97351
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
coreutils 8.31 test `gnulib-tests/test-init.sh` fails when building with musl on AArch64:
```
FAIL: test-init.sh
==================

test-init.sh: failed test: err not empty: Segmentation fault (core dumped)
FAIL test-init.sh (exit status: 1)
```
**To Reproduce**
On an AArch64 platform, type
```
# nix-build -E 'with import <nixpkgs> {}; pkgsMusl.coreutils'
```
and wait for the build to fail.

In case it's hard to check the behaviour because of lack of AArch64 hardware, it's quick and easy to create a m6g.xlarge or a similar instance in AWS:
* Search for the `NixOS-20.03.2351.f8248ab6d9e-aarch64-linux` image in EC2 "community AMIs".
* Be sure to set the storage larger than the default 3GB (20GB works for me).
* The default instance channel is 20.03, but this bug seems to manifest both on 20.03 and unstable.

I also encounter this bug on Raspberry Pi 4, which is also an AArch64 platform.

**Expected behavior**
I expect the build to succeed. At the moment it succeeds if the tests are disabled:
```
# nix-build -E 'with import <nixpkgs> {}; pkgsMusl.coreutils.overrideAttrs(_:{ doCheck = false; })'
/nix/store/39s6s8371b1kfrpv876c5hdmhhr1rnkq-coreutils-8.31
```
Quick smoke test also works:
```
# ./result/bin/echo hello
hello
```
However, I'm not entirely sure, whether the build process is 100% correct, as I'm encountering segfaults with some other packages with musl & AArch64. It would pay off to carefully check the reason why the test fails.

**Additional context**
Encountered this when trying to build musl build of dropbear. The end result segfaults too, but I'm not sure whether this failing test and that segfault are related or not. I will post that as a separate issue.

**Notify maintainers**
@edolstra

**Metadata**
```
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.48 MiB download, 8.17 MiB unpacked):
  /nix/store/27vfb036v448kdyxl4y00aq5hi1qay7k-nix-info
  /nix/store/7dki3h5933rwcr0vqklphcr8axipkvfp-readline-7.0p5
  /nix/store/9m1wd8nz1xjfy8b97fjxkq3g9vj9k2bm-bash-interactive-4.4-p23
  /nix/store/agwbrzyfh666acyvirn8l1wpbn593vxv-bash-interactive-4.4-p23-doc
  /nix/store/glbpf6fa5895m1fy9y5d9n82c172fnjl-bash-interactive-4.4-p23-info
  /nix/store/ri4b46my81zafy5bdhmf858zm5d6w90i-bash-interactive-4.4-p23-man
  /nix/store/rpw05vnjcsz914x0bpckf71n04yg2xbn-bash-interactive-4.4-p23-dev
copying path '/nix/store/agwbrzyfh666acyvirn8l1wpbn593vxv-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/glbpf6fa5895m1fy9y5d9n82c172fnjl-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ri4b46my81zafy5bdhmf858zm5d6w90i-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/27vfb036v448kdyxl4y00aq5hi1qay7k-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/7dki3h5933rwcr0vqklphcr8axipkvfp-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/9m1wd8nz1xjfy8b97fjxkq3g9vj9k2bm-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/rpw05vnjcsz914x0bpckf71n04yg2xbn-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.48, NixOS, 20.03.2351.f8248ab6d9e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2882.51d115ac89d, unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
 - coreutils
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97351
