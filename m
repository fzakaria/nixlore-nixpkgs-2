From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CLion build failure
Date: Tue, 29 Mar 2022 09:47:58 +0000
Message-ID: <166216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166216
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CLion 2021.3.3 derivation fails to build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `jetbrains.clion` to system/user packages
2. `nixos-rebuild`

### Expected behavior
The system rebuilds.

### Screenshots

```
/nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion/bin/format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/sh"
/nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion/bin/restart.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python"
/nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion/bin/clion.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/sh"
/nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion/plugins/remote-dev-server/bin/launcher.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/sh"
checking for references to /build/ in /nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/lkk0hf9h4x85mb4lrsf2sh25qm2i4n18-stdenv-linux/setup: line 87: cd: /nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion-2021.3.3: No such file or directory
error: builder for '/nix/store/ywqpaza1v0wpgvfhvp8a54y8j24kvnbw-clion-2021.3.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ihmd0x2870f94lcqiwf8aah1bdczbgys-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jdcs14nj0ysz1rh4y7alxkx1avdy40fm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5114s9478y1a1rsna05pn2cdk47pma2v-nixos-system-CAPRICA-22.05pre364329.ce8cbe3c01f.drv' failed to build

```

### Additional context

Seems the `clion-$VERSION` folder has been renamed to just `clion`:
```
$ ls -la /nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3
total 11588
drwxr-xr-x    6 nixbld1 nixbld     4096 Mar 29 19:37 .
drwxrwxr-t 5615 root    nixbld 11833344 Mar 29 19:38 ..
drwxr-xr-x    2 nixbld1 nixbld     4096 Mar 29 19:37 bin
drwxr-xr-x    8 nixbld1 nixbld     4096 Mar 29 19:37 clion
drwxr-xr-x    3 nixbld1 nixbld     4096 Mar 29 19:37 libexec
drwxr-xr-x    3 nixbld1 nixbld     4096 Mar 29 19:37 share
```

### Notify maintainers

@Mic92 @edwtjo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 22.05 (Quokka), 22.05pre363214.1d08ea2bd83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(zane): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166216
