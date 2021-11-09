From: "liji-canva" <liji-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Tue, 09 Nov 2021 06:06:14 +0000
Message-ID: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168
X-GitHub-Login: liji-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot build `darwin.diskdev_cmds` on M1 macbook

### Steps To Reproduce
Run
`nix-shell -p darwin.diskdev_cmds -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/788119f78101a10b2c58de0690c23572ac348076.tar.gz` it give errors
```
In file included from /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:20:
In file included from ./sys/disklabel.h:84:
./machine/disklabel.h:34:2: error: architecture not supported
#error architecture not supported
 ^
In file included from /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:20:
./sys/disklabel.h:201:17: error: use of undeclared identifier 'MAXPARTITIONS'
        } d_partitions[MAXPARTITIONS];  /* actually may be more */
                       ^
/private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:176:28: error: use of undeclared identifier 'MAXPARTITIONS'
    lp->d_npartitions    = MAXPARTITIONS; /* number of partitions */
                           ^
/private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:178:29: error: use of undeclared identifier 'MAXPARTITIONS'
    for (index = 0; index < MAXPARTITIONS; index++)
                            ^
4 errors generated.

** BUILD FAILED **

The following build commands failed:
    CompileC /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/Intermediates/diskdev_cmds.build/Release/libdisk.build/Objects-normal/arm64/dkdisklabel.o disklib/dkdisklabel.c normal arm64 c com.apple.compilers.llvm.clang.1_0.compiler
(1 failure)
error: builder for '/nix/store/i9f88zjdaq21b0l8wsiksgv1fxjcw93k-diskdev_cmds-593.drv' failed with exit code 1;
       last 10 log lines:
       > /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/disklib/dkdisklabel.c:178:29: error: use of undeclared identifier 'MAXPARTITIONS'
       >     for (index = 0; index < MAXPARTITIONS; index++)
       >                             ^
       > 4 errors generated.
       >
       > ** BUILD FAILED **
       >
       > The following build commands failed:
       >     CompileC /private/tmp/nix-build-diskdev_cmds-593.drv-0/diskdev_cmds-593/Intermediates/diskdev_cmds.build/Release/libdisk.build/Objects-normal/arm64/dkdisklabel.o disklib/dkdisklabel.c normal arm64 c com.apple.compilers.llvm.clang.1_0.compiler
       > (1 failure)
       For full logs, run 'nix log /nix/store/i9f88zjdaq21b0l8wsiksgv1fxjcw93k-diskdev_cmds-593.drv'.
```
### Expected behavior
Build should be successful and we can open a nix shell.

### Notify maintainers
@matthewbauer

### Metadata
```console
- system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre326916.7053541084b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145168
