From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Sun, 16 Jul 2023 15:57:06 +0000
Message-ID: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to update a system to the latest `nixpkgs-unstable` "release" (`29bcead8405c`) results in the following error:

```
error: output '/nix/store/ibzgyvbn19ddwf40j49rsqxcyiy7bxzp-extra-utils' is not allowed to refer to the following paths:
         /nix/store/qhvwgvvm60s6df4samryixrrzblrlnha-util-linux-2.39-mount
error: 1 dependencies of derivation '/nix/store/8k5bsbpa3ndpji6r9wv70pab1gapaz0n-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkwswshix57mzc34by49rk2ibxsa2jsb-initrd-linux-6.3.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yg32jyqpr85306rbqysvqrfyagjrppl6-nixos-system-tanker-23.11.20230715.29bcead.drv' failed to build
```

### Steps To Reproduce

I don't know how to easily reproduce this. At least for me, it seems to happen because the [ZFS module](https://github.com/NixOS/nixpkgs/blob/29bcead8405cfe4c00085843eb372cc43837bb9d/pkgs/os-specific/linux/zfs/generic.nix#L69) needs to adjusted. So:

Try to update a system that (at least) uses ZFS I guess ...

### Expected behavior

No build failure.

### Screenshots

N/A

### Additional context

It looks like this was caused by #236463.

I'm not sure if the ZFS module is the only place that needs to be adjusted after this PR has landed.

### Notify maintainers

@lheckemann (authored the PR mentioned above)
@ElvishJerricco (approved the PR mentioned above)
@jcumming @jonringer @globin @raitobezarius (ZFS maintainers)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.12, NixOS, 23.11 (Tapir), 23.11.20230715.46ed466`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243820
