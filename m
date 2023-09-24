From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_lqx
Date: Sun, 24 Sep 2023 06:31:56 +0000
Message-ID: <257024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257024
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix build github:nixos/nixpkgs/b40e3d6c2dfaa9b43588d521e8ef498192118b48#linuxKernel.kernels.linux_lqx`

### Build log

At the end of the logs -
```
GOT: make[1]: Leaving directory '/build/source/build'
GOT: make: Leaving directory '/build/source'
warning: unused option: CFS_BANDWIDTH
error: unused option: DEFAULT_BBR2
error: option not set correctly: DEFAULT_TCP_CONG (wanted 'bbr2', got 'cubic')
warning: unused option: MLX5_CORE_EN
warning: unused option: PSI
warning: unused option: RT_GROUP_SCHED
warning: unused option: SCHED_AUTOGROUP
warning: unused option: SCHED_CORE
error: unused option: TCP_CONG_BBR2
```
### Additional context

Introduced at b40e3d6c2dfaa9b43588d521e8ef498192118b48

Suspected offender - (pointed out by @samueldr on Matrix)
```
 > error: unused option: DEFAULT_BBR2
 > error: option not set correctly: DEFAULT_TCP_CONG (wanted 'bbr2', got 'cubic')
```
where the options were removed on https://github.com/damentz/liquorix-package/commit/54b3c81e15264a3afd8c9f69caf6309cc4d09f84 and https://github.com/damentz/liquorix-package/commit/3aba2be1bc50f48463328dd940d2fd7fe600d77d#diff-02c4607130a689d3773e1389b975c9e437d3fadc6174cfddd35a814c35f47ed9L1273-R1279

> "Instead of making separate BBR versions for selection in Kconfig, Google
> opted to just continue updating the upstream BBR.  Set the main BBR
> config as the default congestion control."

### Notify maintainers

@JerrySM64 @thiagokokada

### Metadata
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 6.5.4-zen2, NixOS, 23.05 (Stoat), 23.05.20230922.e9b4b56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(hubble): `""`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-23.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257024
