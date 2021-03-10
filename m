From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build gcc / qemu on riscv64-embedded
Date: Wed, 10 Mar 2021 17:52:47 +0000
Message-ID: <115799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/rxj91snijfnwpm0w1bs58zx8a4qmf2rr-riscv64-none-elf-stage-final-gcc-debug-10.2.0/riscv64-none-elf/sys-include/sys/signal.h:201: note: this is the location of the previous definition
  201 | #define sigismember(what,sig) (((*(what)) & (1<<(sig))) != 0)
      |
In file included from shell.h:42,
                 from shell.c:53:
externs.h:284:12: error: conflicting types for 'gethostname'
  284 | extern int gethostname __P((char *, int));
      |            ^~~~~~~~~~~
In file included from /nix/store/rxj91snijfnwpm0w1bs58zx8a4qmf2rr-riscv64-none-elf-stage-final-gcc-debug-10.2.0/riscv64-none-elf/sys-include/unistd.h:4,
                 from shell.c:46:
/nix/store/rxj91snijfnwpm0w1bs58zx8a4qmf2rr-riscv64-none-elf-stage-final-gcc-debug-10.2.0/riscv64-none-elf/sys-include/sys/unistd.h:300:6: note: previous declaration of 'gethostname' was here
  300 |  int gethostname (char *__name, size_t __len);
      |      ^~~~~~~~~~~
In file included from shell.c:61:
jobs.h:59:8: error: field 'status' has incomplete type
   59 |   WAIT status;  /* The status of this command as returned by wait. */
      |        ^~~~~~
make: *** [Makefile:99: shell.o] Error 1
builder for '/nix/store/4rv603gw4mpbaji59gyik8idlhzr2523-bash-4.4-p23-riscv64-none-elf.drv' failed with exit code 2
cannot build derivation '/nix/store/ckxbgrj7x0yzravq2jal7b3fdcmy05c7-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zcyxqcg04ahz5syz5i0dbyp6sfrk128c-qemu-5.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lzmzx3n59hbb05w829xsv14nxw5gw5r8-riscv64-none-elf-gdb-10.1.drv', '/nix/store/zcyxqcg04ahz5syz5i0dbyp6sfrk128c-qemu-5.2.0.drv' failed
```
**To Reproduce**
Put this in a `shell.nix` :
```
let
  pkgs = import <nixpkgs> {
    crossSystem = (import <nixpkgs/lib>).systems.examples.riscv64-embedded;
  };

  shell = { mkShell, qemu, gdb, dtc }: mkShell {
    nativeBuildInputs = [ qemu gdb dtc ];
  };

in pkgs.callPackage shell {}
```
Run `nix-shell shell.nix` and wait a 2-3 minutes

**Expected behavior**
No crash.

**Additional context**
I'm on NixOS unstable, last updated today.

**Notify maintainers**
@eelco

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 21.05pre275232.29b0d4d0b60 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre275232.29b0d4d0b60, home-manager"`
 - channels(u53r): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/115799
