From: "c4milo" <c4milo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I cannot install redpanda on an MacOS M1 (arm64)
Date: Mon, 30 Jan 2023 23:59:15 +0000
Message-ID: <213672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213672
X-GitHub-Login: c4milo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
❯ nix-env -i redpanda
installing 'redpanda-22.3.5'
these 2 derivations will be built:
  /nix/store/zvl76842036g5bmpbsx3wxj4vrs5clmm-source.drv
  /nix/store/ba069jiscprcza2i4ip9570xq7vjgkcv-redpanda-22.3.5.drv
building '/nix/store/zvl76842036g5bmpbsx3wxj4vrs5clmm-source.drv'...

trying https://github.com/redpanda-data/redpanda/releases/download/v22.3.5/rpk-darwin-arm64.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 10.9M  100 10.9M    0     0  3629k      0  0:00:03  0:00:03 --:--:-- 5689k
unpacking source archive /private/tmp/nix-build-source.drv-0/rpk-darwin-arm64.zip
error: hash mismatch in fixed-output derivation '/nix/store/zvl76842036g5bmpbsx3wxj4vrs5clmm-source.drv':
         specified: sha256-pvOVvNc8lZ2d2fVZVYWvumVWYpnLORNY/3o1t4BN2N4=
            got:    sha256-izcyhnKNAGnntoIBlENH7mIoWtvUiNnjXmBV+AAxZgw=
error: 1 dependencies of derivation '/nix/store/ba069jiscprcza2i4ip9570xq7vjgkcv-redpanda-22.3.5.drv' failed to build

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -i redpanda

### Expected behavior
I would expect `rpk` to be installed and be able to launch Redpanda on Docker Desktop using `rpk container start`

### Screenshots
https://user-images.githubusercontent.com/41681/215623658-fd5a281b-c5d3-492e-911e-e99d5c9c1d8e.png

### Notify maintainers
@r-ryantm, @happysalada

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/a9m19b8d05hh928fp4i907cahjdy73dm-nix-info
  /nix/store/cprg7118b6i1kcaiqg1lmvs44n91v2lr-DarwinTools-1
copying path '/nix/store/cprg7118b6i1kcaiqg1lmvs44n91v2lr-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/a9m19b8d05hh928fp4i907cahjdy73dm-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213672
