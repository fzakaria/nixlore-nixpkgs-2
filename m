From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/{sway,cage,cagebreak}: Fix the tests on aarch64-linux
Date: Thu, 27 May 2021 18:42:45 +0000
Message-ID: <124688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124688
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Since the update to wlroots 0.13 (e03dde82a74) the default VGA card
    isn't supported anymore and we needed to switch to virtio (qxl didn't
    work either). However, as it turned out "-vga virtio" (28b8cff301f)
    broke the test on AArch64. Luckily there's a third option that works on
    all three supported platforms: virtio-gpu-pci

    According to [0] "This device lacks VGA compatibility mode but is
    otherwise identical to the virtio vga device. UEFI firmware can handle
    this, and if your guests has drivers too you can use this instead of
    virtio-vga. This will reduce the attack surface (no complex VGA
    emulation support) and reduce the memory footprint by 8 MB (no pci
    memory bar for VGA compatibility). This device can be placed in a PCI
    Express slot."
    So in the end this seems like the ideal choice :)
    See also [1].

    [0]: https://www.kraxel.org/blog/2019/09/display-devices-in-qemu/#virtio-gpu-pci
    [1]: https://patches.openembedded.org/patch/164351/

###### Motivation for this change

~~WIP, not sure if this works but from what I found online it should.~~
Nice, it does work: https://github.com/NixOS/nixpkgs/pull/124688/checks?check_run_id=2687957185

~~TODOs in case it works: Cage, Cagebreak + proper commit message.~~

According to https://patches.openembedded.org/patch/164351/:
> If using qemu-system-aarch64 or qemu-system-arm with the options, an error
occured as follows:
>  qemu-system-aarch64: Virtio VGA not available
> this commit fixes the error to use -device virtio-gpu-pci instead of
-vga virtio.

And https://www.kraxel.org/blog/2019/09/display-devices-in-qemu/#virtio-gpu-pci also seems like a good source.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124688
base-commit: f9b26b91a44df64e8e6c03ed2236c7f7b6a56d35
