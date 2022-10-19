From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Since systemd-251.3 mdadm doesn't start at boot time
Date: Wed, 19 Oct 2022 19:30:09 +0000
Message-ID: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It started when I tried to update the system by updating the `nixpkgs` after which I could not boot the system.

My layout is next:
```
nvme0n1               259:0    0  1,8T  0 disk
└─nvme0n1p1           259:4    0  1,8T  0 part
  └─md127               9:127  0  3,6T  0 raid0
    └─encroot         254:0    0  3,6T  0 crypt
      ├─fasta-root    254:2    0  3,5T  0 lvm   /nix/store
      │                                         /
      └─fasta-swap    254:3    0  129G  0 lvm
nvme1n1               259:1    0  1,8T  0 disk
├─nvme1n1p1           259:2    0    5G  0 part  /boot
└─nvme1n1p2           259:3    0  1,8T  0 part
  └─md127               9:127  0  3,6T  0 raid0
    └─encroot         254:0    0  3,6T  0 crypt
      ├─fasta-root    254:2    0  3,5T  0 lvm   /nix/store
      │                                         /
      └─fasta-swap    254:3    0  129G  0 lvm
```
The `encroot` is an encrypted `pv` occupying the `md127` the `raid0` array configured with `mdadm`. The `fasta/root` is my root partition with `ext4` on it.

So, to boot the system initrd scripts must first initialize the array `md127` with `mdadm`, then decrypt `encroot` asking me to type the password, then initialize the `fasta` vg and mount the `fasta/root` as root file system.

This had been perfectly working before I updated `nixpkgs` at some point. After update the systemd printed the message `Waiting the device /...` at early stage of boot (no root partition mounted). This device by UUID is definitely `md127` which didn't initialized.

I decided to bisect the `nixpkgs` to figure out which commit caused the problem, and here is bisect log:
```
git bisect start
# status: waiting for both good and bad commits
# good: [ce49cb7792a7ffd65ef352dda1110a4e4a204eac] neovim: pass the --clean flag to only use wrapped rc
git bisect good ce49cb7792a7ffd65ef352dda1110a4e4a204eac
# status: waiting for bad commit, 1 good commit known
# bad: [36cc29d837e7232e3176e4651e8e117a6f231793] Merge pull request #185621 from tjni/fix-3mux
git bisect bad 36cc29d837e7232e3176e4651e8e117a6f231793
# bad: [efb7405702e62f6edbdcfcacd2ce3e56aa9de40a] Merge pull request #183986 from r-ryantm/auto-update/catch2
git bisect bad efb7405702e62f6edbdcfcacd2ce3e56aa9de40a
# bad: [361072ab382e527f47fc4170df6dc82d1c691190] nrfutil: 6.1.3 -> 6.1.6
git bisect bad 361072ab382e527f47fc4170df6dc82d1c691190
# bad: [5857574d45925585baffde730369414319228a84] Merge pull request #183307 from Djabx/autoUpgrabe-boot
git bisect bad 5857574d45925585baffde730369414319228a84
# bad: [4b9ec37bffd0d5cca19b4f574c7a9b271d44ee13] vim-vint: set meta.mainProgram
git bisect bad 4b9ec37bffd0d5cca19b4f574c7a9b271d44ee13
# skip: [64d382d608158fc7c739ad9a0d2bf665c95ca5a4] python3Packages.tensorboard_plugin_profile: 2.5.0 -> 2.8.0
git bisect skip 64d382d608158fc7c739ad9a0d2bf665c95ca5a4
# bad: [50d51b452225c312635dcdca58b62b75f6169fde] python3Packages.pymdown-extensions: 9.4 -> 9.5
git bisect bad 50d51b452225c312635dcdca58b62b75f6169fde
# bad: [4775efd1f48bd2df2e41aeea2b4137f6c2b51daf] python3Packages.chardet: 4.0.0 -> 5.0.0
git bisect bad 4775efd1f48bd2df2e41aeea2b4137f6c2b51daf
# bad: [bbe8931b36199d505042195cc86b24a7d776f78a] pipewire: 0.3.55 -> 0.3.56
git bisect bad bbe8931b36199d505042195cc86b24a7d776f78a
# good: [0f4858cb394553bfbae7254e3b0e550c783f6f8e] Merge pull request #181359 from SuperSandro2000/python310Packages.zipp
git bisect good 0f4858cb394553bfbae7254e3b0e550c783f6f8e
# good: [a8cdd8a284bab0458b7411af1b1d86abe7ecb273] Merge pull request #181170 from trofi/update-kmod
git bisect good a8cdd8a284bab0458b7411af1b1d86abe7ecb273
# bad: [1ae70f1c80a17547fe18c5f6086ddc9f275d94b3] Merge staging-next into staging
git bisect bad 1ae70f1c80a17547fe18c5f6086ddc9f275d94b3
# good: [111abd87ca2376ba3b31f6ab347ae3974e5c53af] Merge pull request #168590 from amjoseph-nixpkgs/stdenv-disallowedReferences
git bisect good 111abd87ca2376ba3b31f6ab347ae3974e5c53af
# bad: [3eb1aa774944136d52f7f7f6a1c0e17e0dfcdd96] Merge pull request #179681 from Mic92/systemd
git bisect bad 3eb1aa774944136d52f7f7f6a1c0e17e0dfcdd96
# bad: [a14d1a2e7e8c19087897bc646a37f50096b736b1] systemd: 250.4 -> 251.3
git bisect bad a14d1a2e7e8c19087897bc646a37f50096b736b1
# first bad commit: [a14d1a2e7e8c19087897bc646a37f50096b736b1] systemd: 250.4 -> 251.3
```
The same system configuration was tested, only the `nixpkgs` commit was changing.

Reboot followed each step of bisect, so it took several days to finish :(

Finally, the problem is that systemd doesn't initialize the array with `mdadm` in which the whole system lives.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout any commit from `a14d1a2e7e8c19087897bc646a37f50096b736b1` to `32096899af23d49010bd8cf6a91695888d9d9e73` of the `nixpkgs`
2. Try to build the system with storage layout as shown above

### Expected behavior

At early stage of boot (initrd loaded, but lot root partibion) systemd scripts initialize the array `md127` with `mdadm`, then decrypt `encroot` asking me to type the password, then initialize the `fasta` vg and mount the `fasta/root` as root file system.

### Additional context

This does not happen if checkout some commit before the `a14d1a2e7e8c19087897bc646a37f50096b736b1` of `nixpkgs`, with exactly same system configuration.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon), 22.11.git.ce49cb7792a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196800
