From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libselinux doesn't cross-compile from i686
Date: Sat, 30 Oct 2021 21:22:03 +0000
Message-ID: <143903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143903
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cross-compiling libselinux from i686 currently fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A pkgsi686Linux.pkgsCross.raspberryPi.libselinux '<nixpkgs>'`

### Expected behavior
The derivation builds successfully.

### Additional context
The build fails with
```
armv6l-unknown-linux-gnueabihf-gcc: error: unrecognized command-line option '-mno-tls-direct-seg-refs'
```
This boils down to a line in the Makefile using `uname -m` to detect the architecture, which gives the wrong answer for cross-compiles. This should be fixed upstream too, but could be fixed by patching the Makefile in the meantime.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[nix-shell:~/cross-system]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.74, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3892.70904d4a992, unstable-21.11pre323695.9aeeb7574fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143903
