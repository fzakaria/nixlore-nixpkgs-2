From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RISCV compilation fails with newlib-nano
Date: Mon, 08 Aug 2022 10:27:04 +0000
Message-ID: <185653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185653
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Variant `newlib-nano` doesn't seem to build against riscv systems.

### Steps To Reproduce
Add the following platform description and build:
```
crossSystem = {
   config = "riscv32-none-elf";
   libc = "newlib";
   abi = "ilp32";
};
```
Then change the `libc` attribute to `newlib-nano`:
```
crossSystem = {
   config = "riscv32-none-elf";
   libc = "newlib-nano";
   abi = "ilp32";
};
```
It will throw the following error:
```
make[5]: Leaving directory '/build/newlib-4.1.0/riscv32-none-elf/newlib/libc'
make[4]: *** [Makefile:683: all-recursive] Error 1
make[4]: Leaving directory '/build/newlib-4.1.0/riscv32-none-elf/newlib/libc'
make[3]: *** [Makefile:641: all-recursive] Error 1
make[3]: Leaving directory '/build/newlib-4.1.0/riscv32-none-elf/newlib'
make[2]: *** [Makefile:452: all] Error 2
make[2]: Leaving directory '/build/newlib-4.1.0/riscv32-none-elf/newlib'
make[1]: *** [Makefile:8492: all-target-newlib] Error 2
make[1]: Leaving directory '/build/newlib-4.1.0'
make: *** [Makefile:879: all] Error 2

```
### Expected behavior
Should build variant newlib-nano with above platform description with no issues.

### Additional context
Newlib is an open-source implementation of the standard C library. Variant `newlib-nano` targets memory constrained systems.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11pre397509.168d1c57890`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(nuno): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185653
