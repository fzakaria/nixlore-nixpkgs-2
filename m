From: "0xb1b1" <0xb1b1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failed: libraries/libelf
Date: Wed, 27 Jul 2022 01:56:42 +0000
Message-ID: <183044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183044
X-GitHub-Login: 0xb1b1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build /libraries/libelf for NixOS 22.05 Quokka
2. wait until all attempts at connecting to https://fossies.org/ time out 

### Build log
```
-- SNIP --
error: unable to download 'https://fossies.org/linux/misc/old/libelf-0.8.13.tar.gz': Timeout was reached (28)
error: builder for '/nix/store/5s87b3i5xfdd1mrl2haavfjrzfp4w4zf-libelf-0.8.13.tar.gz.drv' failed with exit code 1
-- SNIP --
```

### Additional context
https://fossies.org:443 is down worldwide.
Other affected packages: [misc/pstree/default.nix](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/misc/pstree/default.nix) (via `grep -R "fossies.org" .`)

### Notify maintainers
@Stunkymonkey (via `git blame`)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1974.d1ca40ea766`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(voxel): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183044
