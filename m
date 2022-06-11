From: "Jiehong" <Jiehong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmd 2.097.2 build broken on 22.05 (x86_64)
Date: Sat, 11 Jun 2022 18:05:35 +0000
Message-ID: <177320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177320
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug


### Steps To Reproduce
Steps to reproduce the behavior:
1. update to latest 22.05
2. nix-shell -p dmd


### Expected behavior
Build should work, or be marked as broken.

### Screenshots / Logs

```
(...)
make[1]: Leaving directory '/build/druntime/test/lifetime'
2 modules passed unittests
2 modules passed unittests
make[1]: Leaving directory '/build/druntime/test/gc'
error: builder for '/nix/store/hyj1j2pb9im7akmnsq68wz3lqf5bhcnj-dmd-2.097.2.drv' failed with exit code 2;
       last 10 log lines:
       >     p = 0x7ffff7725000, size = 10, parent = (nil)
       >     p = 0x7ffff7bbe000, size = 32768, parent = (nil)
       >     p = 0x7ffff7bc7000, size = 4113, parent = (nil)
       > 2 modules passed unittests
       > 2 modules passed unittests
       > rm generated/linux/release/64/large_aggregate_destroy_21097
       > make[1]: Leaving directory '/build/druntime/test/lifetime'
       > 2 modules passed unittests
       > 2 modules passed unittests
       > make[1]: Leaving directory '/build/druntime/test/gc'
       For full logs, run 'nix log /nix/store/hyj1j2pb9im7akmnsq68wz3lqf5bhcnj-dmd-2.097.2.drv'.

```


### Notify maintainers
@ThomasMader 
@lionello 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.751.8b66e3f2ebc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177320
