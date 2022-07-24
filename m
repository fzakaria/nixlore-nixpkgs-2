From: "toon23" <toon23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-kyocera: source link is broken
Date: Sun, 24 Jul 2022 13:41:09 +0000
Message-ID: <182699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182699
X-GitHub-Login: toon23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. export NIXPKGS_ALLOW_UNFREE=1
2. nix shell nixpkgs#cups-kyocera --impure

### Build log
```
error: builder for '/nix/store/yilabkfghcx6aykvvmxp4n4i5zv5ywrr-source.drv' failed with exit code 1;
       last 10 log lines:
       > Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
       >   0   232    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
       > curl: (22) The requested URL returned error: 502
       > Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
       >   0   232    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
       > curl: (22) The requested URL returned error: 502
       > Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
       >   0   232    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0
       > curl: (22) The requested URL returned error: 502
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/yilabkfghcx6aykvvmxp4n4i5zv5ywrr-source.drv'.
error: 1 dependencies of derivation '/nix/store/qp6mbmsmm7ks075il3h9xsyjscyd32k0-cups-kyocera-1.1203.drv' failed to build
```

### Additional context
 "Bad Gateway" error if I try to download the [source](https://cdn.kyostatics.net/dlc/ru/driver/all/linuxdrv_1_1203_fs-1x2xmfp.-downloadcenteritem-Single-File.downloadcenteritem.tmp/LinuxDrv_1.1203_FS-1x2xMFP.zip).

### Notify maintainers
@vanzef

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220722.e3583ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(toon): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/v039w5dpnfqy2qvqq04a489s8zqvr4di-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182699
