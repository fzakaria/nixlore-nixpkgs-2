From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newlib-nano with RiscV fails to build
Date: Tue, 18 Apr 2023 06:07:59 +0000
Message-ID: <226796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226796
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Make steps seem to finish but copy reports missing file.
```
make[2]: Leaving directory '/build/newlib-4.3.0.20230120/riscv32-none-elf/libgloss'
make[1]: Leaving directory '/build/newlib-4.3.0.20230120'
cp: cannot stat 'librdimon.a': No such file or directory
```
### Steps To Reproduce

I have the following toolchain for ESP32-C3:
```
pkgsCross = import pkgs.path {
  localSystem = pkgs.stdenv.buildPlatform.system;
  crossSystem = {
    config = "riscv32-none-elf";
    libc = "newlib-nano";
    gcc.arch = "rv32imc";
  };
};
```
I try to build gcc from `pkgsCross`.

### Expected behavior
Successful build.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230328.147d90b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226796
