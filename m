From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fio (cross-compiling)
Date: Wed, 26 Jul 2023 22:48:05 +0000
Message-ID: <245617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245617
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fio on x86_64 linux for aarch64 linux

### Build log

```
fio-aarch64-unknown-linux-gnu> unpacking sources
fio-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/wqjdivxvz5wf2qffd7wpbrxhbxq7k4ac-source
fio-aarch64-unknown-linux-gnu> source root is source
fio-aarch64-unknown-linux-gnu> patching sources
fio-aarch64-unknown-linux-gnu> updateAutotoolsGnuConfigScriptsPhase
fio-aarch64-unknown-linux-gnu> configuring
fio-aarch64-unknown-linux-gnu> configure flags: --prefix=/nix/store/22hmcscg2w7j8jhdyhn2q7yb8l5cqa3l-fio-aarch64-unknown-linux-gnu-3.34 --build=x86_64-unknown-
linux-gnu --host=aarch64-unknown-linux-gnu
fio-aarch64-unknown-linux-gnu> Bad option --build=x86_64-unknown-linux-gnu
fio-aarch64-unknown-linux-gnu> Bad option --host=aarch64-unknown-linux-gnu
fio-aarch64-unknown-linux-gnu> --prefix=               Use this directory as installation prefix
fio-aarch64-unknown-linux-gnu> --cpu=                  Specify target CPU if auto-detect fails
fio-aarch64-unknown-linux-gnu> --cc=                   Specify compiler to use
fio-aarch64-unknown-linux-gnu> --extra-cflags=         Specify extra CFLAGS to pass to compiler
```

### Additional context

fio doesn't use Autoconf. Please see https://github.com/axboe/fio/blob/master/README.rst?plain=1#L159

```
To build fio with a cross-compiler::

 $ make clean
 $ make CROSS_COMPILE=/path/to/toolchain/prefix
```

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
/nix/store/a7f7xfp9wyghf44yv6l6fv9dfw492hd3-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-50-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245617
