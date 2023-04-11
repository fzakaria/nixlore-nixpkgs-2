From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.linux_6_2
Date: Tue, 11 Apr 2023 15:24:04 +0000
Message-ID: <225756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225756
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `nix build nixpkgs#pkgsCross.riscv64.linux_6_2`

### Build log
Console
```
error: cycle detected in build of '/nix/store/2xhadkswmwy36qjhdrv5yn2r29k6crna-linux-riscv64-unknown-linux-gnu-6.2.10.drv' in the references of output 'dev' from output 'out'
```
[log](https://gist.github.com/leifhelm/a0bc388ecdbabc3402721136ae00ab67)

### Additional context

Compiling it natively does not help (needed to disable checks in meson).

### Notify maintainers

@alyssais

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230409.fd531de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225756
