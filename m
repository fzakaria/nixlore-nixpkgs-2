From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runc: missing reverse device mapping in /dev
Date: Sat, 01 Apr 2023 13:41:59 +0000
Message-ID: <224217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224217
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As described in the changelog of #223939, runc uses the `/dev/{char/block}` reverse `major:minor` symlinks to discover what to mount in the container.
While this appears to be handled properly for devices that rely on the kernel to create device nodes, any driver that uses manual node creation (like nvidia through udev) does not create these reverse mappings and runs into this issue.

### Steps To Reproduce

1. build configuration with the nvidia driver enabled
2. look in `/dev/char` and see that none of the `/dev/nvidia*` nodes are symlinked there.

### Expected behavior

Creation of appropriate symlinks in `/dev/{char/block}`. Currently I am only aware of the nvidia driver but I'm sure there are other packages that rely on manual `mknod` that have this issue.

### Additional context

runc issue: https://github.com/opencontainers/runc/issues/3708
nvidia-modprobe commit: https://github.com/NVIDIA/nvidia-modprobe/commit/ec487af278c3603f785e6829023dc1675c66a236

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-zen1, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224217
