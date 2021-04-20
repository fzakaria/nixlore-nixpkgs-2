From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] iso-image: Fix GRUB graphical menu on AArch64
Date: Tue, 20 Apr 2021 19:47:37 +0000
Message-ID: <119974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119974
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


![IMG_20210420_202309](https://user-images.githubusercontent.com/132835/115480767-2f841700-a219-11eb-8d13-475a537d053f.jpg)

This is going to get a bit confusing later on. Be warned.

First, there's a commit to introduce a hidden menu entry option to GRUB. The patch comes from the upstream mailing list. The patch is used by SUSE for the same purpose we'll be using it, to provide a hotkey to force the "console" GRUB menu to be used.

The second commit fixes file paths. They were prefixed with `(hd0)`, which turns out is not needed here. The EFI volume used for boot is already the "PWD".

The third commit introduces the required changes so that the console interface can be used. And here's where it gets confusing. GRUB supports the `serial` interface, which is for when *GRUB itself* speaks to a serial device. On AArch64, serial interfaces with U-Boot will not be used by *GRUB itself*. Rather, the *console* is present. The console is the text interface provided by the UEFI firmware. So this change is a total no-op for serial users, like `qemu ... -serial mon:stdio`.

The last two commits are about rEFInd. There was an uninvestigated issue with the rEFInd entry. It wouldn't work on qemu, when the image was used as a `-cdrom`. Turns out GRUB apparently cannot chainload the EFI program from `(cd0)`. The same issue can be observed on U-Boot on AArch64. The first commit adds rEFInd for AArch64, the second hides the menu entry from being shown in "cd" situations, where GRUB wouldn't be able to load it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

And:

 - Tested with qemu and OVMF.
 - Tested on misc. SBCs with U-Boot's UEFI implementation

~~Currently draft since I've just realized how to fix the rEFInd menu option for AArch64.~~ Won't work, but it's not an AArch64 issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119974
base-commit: e694182338984855c6446a222f91b827f5faf126
