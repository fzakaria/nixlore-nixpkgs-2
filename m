From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux 5.15.99 freezes at i915 module loading, breaks boot
Date: Sun, 12 Mar 2023 23:48:50 +0000
Message-ID: <220914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220914
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating my NixOS 22.11 system regularly, I discovered that it does not boot anymore:

![photo of laptop screen with stuck boot, main description below](https://user-images.githubusercontent.com/1479555/224580717-9fd9c17d-4b6f-4c36-8005-f5b08f3e4f01.jpg)

The NixOS stage 1 gets stuck after `loading module i915...`. The system does not react anymore to output other than pressing the main power button, e.g. a Ctrl+Alt+Del is ignored as well.

At a successful boot, as shown below, the next module to be loaded is Btrfs, as this is the filesystem for both my `/` (my `/boot/` partition is using vfat though):

![photo of laptop screen with successful boot, the next modules loaded are btrfs, dm_mod; udev is run, and a prompt asks for the FDE password](https://user-images.githubusercontent.com/1479555/224580909-2f3e3c0c-7f97-4a7a-a6cc-7935abbbcd9f.jpg)

By bisecting the nixpkgs release-22.11 branch, I was able to bisect this issue to the linux kernel update from 5.15.97 -> 5.15.99:


```
git bisect start
# Status: warte auf guten und schlechten Commit
# bad: [b628dd9754bb9ba46e5bb4a4775fb00db12e68ce] Merge pull request #220640 from LeSuisse/nifi-22.11-vulnerabilities
git bisect bad b628dd9754bb9ba46e5bb4a4775fb00db12e68ce
# Status: warte auf gute(n) Commit(s), schlechter Commit bekannt
# good: [96e18717904dfedcd884541e5a92bf9ff632cf39] Merge pull request #217694 from NixOS/backport-214746-to-release-22.11
git bisect good 96e18717904dfedcd884541e5a92bf9ff632cf39
# good: [91356c6fb2c02e1dd9db82e276b1173079500399] [22.11] python3Packages.werkzeug: 2.2.2 -> 2.2.3 (#220050)
git bisect good 91356c6fb2c02e1dd9db82e276b1173079500399
# bad: [5eb98948b66de29f899c7fe27ae112a47964baf8] Merge pull request #218966 from NixOS/backport-218860-to-release-22.11
git bisect bad 5eb98948b66de29f899c7fe27ae112a47964baf8
# good: [db48f250c80810d639de9df073670f431784bb93] Merge pull request #220432 from NixOS/backport-220386-to-release-22.11
git bisect good db48f250c80810d639de9df073670f431784bb93
# bad: [65c58da9fb170d2789806ee3847ef0d26b6433f4] linux/hardened/patches/5.15: 5.15.96-hardened1 -> 5.15.98-hardened1
git bisect bad 65c58da9fb170d2789806ee3847ef0d26b6433f4
# good: [824f886682fc893e6dbf27114e5001ebf2770ea1] Merge pull request #219967 from NixOS/backport-219803-to-release-22.11
git bisect good 824f886682fc893e6dbf27114e5001ebf2770ea1
# bad: [db6b668d1d778c698873fe4c27a9c971a6ceeabc] linux: 6.2 -> 6.2.3
git bisect bad db6b668d1d778c698873fe4c27a9c971a6ceeabc
# bad: [4e229f4beceb7e8a5ae81f9b96ff7955fa45d3be] linux: 6.1.15 -> 6.1.16
git bisect bad 4e229f4beceb7e8a5ae81f9b96ff7955fa45d3be
# bad: [c022e1da3c960fc68fc4145fdcf10fd502de9d41] linux: 5.15.97 -> 5.15.99
git bisect bad c022e1da3c960fc68fc4145fdcf10fd502de9d41
# first bad commit: [c022e1da3c960fc68fc4145fdcf10fd502de9d41] linux: 5.15.97 -> 5.15.99
```

### Steps to reproduce

You need a NixOS installation booting directly from a Btrfs partition, like done [in my system configuration](https://git.orlives.de/schmittlauch/nixconfigs/src/commit/be95925e386ff52aecdc334ab028de159e58d5c4/nixos/hardware-configuration.nix#L37). The rest of my system config can be [found here](https://git.orlives.de/schmittlauch/nixconfigs/src/commit/be95925e386ff52aecdc334ab028de159e58d5c4/nixos/configuration.nix)

**Next steps**: I'll try to gather more detailed kernel logs within the next days and report back, still feel free to ask for specific log information.
Additionally, kernel 5.15.101 has already been released upstream (but not yet reached release-22.11). I'll try whether the issue is fixed there. I'll try the same with the latest 6.2.x kernel release.

## Technical details

hardware: Lenovo Thinkpad T440S
CPU: i7-4600U -> graphics: Intel HD 4400

**Note:** The output below resembles the state of my system when built on and booted from the ***last commit where the issue did not appear***, as I of course could not run it from a non-booting system.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.3042.5eb98948b66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(user): `"NUR, home-manager-22.11.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220914
