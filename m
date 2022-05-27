From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test errors when building git from source on armv7l-linux
Date: Fri, 27 May 2022 13:02:35 +0000
Message-ID: <174934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174934
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

1. (On an `armv7l-linux` machine) run `nix-build '<nixpkgs>' -A git`.

### Build log
```console
$ nix-build '<nixpkgs>' -A git
this derivation will be built:
  /nix/store/1y3ci5fa1dbmcmmn58wgfx6lap2zp2np-git-2.36.0.drv
building '/nix/store/1y3ci5fa1dbmcmmn58wgfx6lap2zp2np-git-2.36.0.drv'...
...
t3800-mktag.sh ..................................... ok
t3904-stash-patch.sh ............................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/8 subtests
t3905-stash-include-untracked.sh ................... ok
t3701-add-interactive.sh ........................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 3/70 subtests
t3908-stash-in-worktree.sh ......................... ok
...
Test Summary Report
-------------------
t3904-stash-patch.sh                             (Wstat: 256 Tests: 8 Failed: 1)
  Failed test:  8
  Non-zero exit status: 1
t3701-add-interactive.sh                         (Wstat: 256 Tests: 70 Failed: 3)
  Failed tests:  25, 35, 58
  Non-zero exit status: 1
Files=949, Tests=24136, 1672 wallclock secs (18.75 usr  7.84 sys + 2327.43 cusr 3439.82 csys = 5793.84 CPU)
Result: FAIL
make[1]: *** [Makefile:56: prove] Error 1
make[1]: Leaving directory '/tmp/nix-build-git-2.36.0.drv-0/git-2.36.0/t'
make: *** [Makefile:2949: test] Error 2
```
[Full log](https://gist.github.com/kip93/116619dbba0a2c64e8422600ceea0249)

### Additional context

* Sandbox disabled because of running into #124372.
  ```console
  $ cat /etc/nix/nix.conf
  filter-syscalls = true
  sandbox = false
  auto-optimise-store = true
  max-jobs = auto
  experimental-features = nix-command
  ```
* Also tested on an `x86_64-linux` machine where it built successfully (with substitutes disabled).

### Notify maintainers

Based on [pkgs/applications/version-management/git-and-tools/git/default.nix#L388](https://github.com/NixOS/nixpkgs/blob/41cc1d5d9584103be4108c1815c350e07c807036/pkgs/applications/version-management/git-and-tools/git/default.nix#L388):
* @primeos
* @wmertens
* @globin

### Metadata
```console
$ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"armv7l-linux"`
 - host os: `Linux 5.15.32-v7l+, Raspbian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(pi): `"nixpkgs"`
 - nixpkgs: `/home/pi/.nix-defexpr/channels/nixpkgs`
$ cat ~/.nix-defexpr/channels/nixpkgs/.git-revision
41cc1d5d9584103be4108c1815c350e07c807036
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174934
