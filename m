From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest update to 22.05.2785 broke zfs-on-root
Date: Tue, 30 Aug 2022 21:59:00 +0000
Message-ID: <189027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189027
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I did a `nixos-rebuild switch --upgrade` and afterwards I could no longer boot off my zfs root; at Stage 1 it would error with `modprobe: ERROR: could not insert 'zfs': Invalid argument`. The break seems to have occurred with a change to `22.05.2785.cc634d9aa08` from `22.05.2777.16236dd7e33` . I am only sourcing (supposedly) zfs-compatible kernels in my zfs config, via `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a zfs on root according to the [excellent instructions for nixos over at openzfs](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html)
2. Upgrade to 22.05.2785
3. Borked

### Expected behavior
I'd be able to boot

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Madouura @jonringer @hmenke
(I tried to tag relevant-seeming people from the git blame of linux/zfs/default.nix, please correct if in error!)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.19, NixOS, 22.05 (Quokka), 22.05.2777.16236dd7e33`         - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189027
