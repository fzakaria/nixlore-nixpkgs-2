From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Fri, 15 Sep 2023 12:26:59 +0000
Message-ID: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Intel AX210-family Wifi in my Framework 13 (11th gen) is recognized by an old generation install (kernel 6.4.8), not by a new install with kernel 6.5.1, but again if I move kernelPackages to linuxPackages_6_4 and get kernel version 6.4.15.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install nixos with `kernelPackages = linuxPackages_latest;` on a Framework 13 11th gen
2. Note wifi not listed in ifconfig, only loopback
3. rebuild NixOS with `kernelPackages = linuxPackages_6_4;` and switch (an Ethernet adapter is necessary!)
4. Wifi is now working

### Expected behavior
Wifi works on latest kernel.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I can provide dmesg dumps after work from the failing kernel version if these are deemed helpful.

### Notify maintainers

@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.15, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255288
