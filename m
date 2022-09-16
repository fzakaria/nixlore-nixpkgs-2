From: "hahey" <hahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Installation/Build Failure] libva1-minimal for installing steam-run (for playonlinux)
Date: Fri, 16 Sep 2022 14:50:12 +0000
Message-ID: <191505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191505
X-GitHub-Login: hahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot install playonlinux because of the dependency stream-run fails to be installed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run  `nix-env -iA nixos.steam-run` or `nix-env -iA nixos.playonlinux`
2. the build fails at 22.05.3065.178fea1414a (Quokka) and shows the following errors:
```console
install flags: SHELL=/nix/store/fm6jbbwyn37annlbkbdpsklxlqljzz7x-bash-5.1-p16/bin/bash pkgconfigdir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/lib/pkgconfig m4datadir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/share/aclocal aclocaldir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/share/aclocal dummy_drv_video_ladir=\$\(out\)/lib/dri install
make: *** No rule to make target 'install'.  Stop.
error: builder for '/nix/store/kws1b20aw074zdfs63kizj31pya5ls1s-libva-minimal-1.8.3.drv' failed with exit code 2;
       last 10 log lines:
       > automake: project, to avoid future incompatibilities.
       > autoreconf: Leaving directory '.'
       > configuring
       > fixing libtool script ./ltmain.sh
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > install flags: SHELL=/nix/store/fm6jbbwyn37annlbkbdpsklxlqljzz7x-bash-5.1-p16/bin/bash pkgconfigdir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/lib/pkgconfig m4datadir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/share/aclocal aclocaldir=/nix/store/qblq4sr2jvb45sya65wwpiyfzhiflcxs-libva-minimal-1.8.3-dev/share/aclocal dummy_drv_video_ladir=\$\(out\)/lib/dri install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run 'nix log /nix/store/kws1b20aw074zdfs63kizj31pya5ls1s-libva-minimal-1.8.3.drv'.
error: 1 dependencies of derivation '/nix/store/r3851xidrdsjwk6pzkmpkfjgz5x8lg8n-libva-1.8.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2p32jpv2ba3l0wdqw8s6njf15484zvnw-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/acbrkrc66ahwcdbx79kw2jykfqcpynd8-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcg8bvaksvs003lm0ihry5ph7sz0j1z1-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mpqh79kqn52490wh41m5z9s0gypl3bxn-steam-run.drv' failed to build
```

### Expected behavior
Maybe libva1 and libva1-minimal hashes should be corrected (?) and playonlinux should be installed.

### Notify maintainers
@jonringer for playonlinux

Thank you very much in advance!!!

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.3065.178fea1414a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nix-ld, nixos-22.05"`
 - channels(--REDACTED--): `"home-manager, nixos-22.05-22.05.2361.45c9736ed69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191505
