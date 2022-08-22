From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests: assert a machine cannot boot
Date: Mon, 22 Aug 2022 21:33:39 +0000
Message-ID: <187920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187920
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the feature

I would like to perform all kind of low-level UEFI/BIOS testing and to this end, I would like to write trivial tests like enabling SecureBoot and not signing my boot keys, rebooting and seeing that EFI firmware do not boot me in NixOS.

There are multiple approaches to this:

- I do not think there is a structured way to read the current state of the boot process without reading the guest memory and scanning for patterns, plus, it is most likely firmware-dependant, therefore, I suggest a timeout-based approach, which can be fragile under load.
- It would be great to interact/play/read the EFI vars state, I do not know how much they are supposed to be implementation-details but I assume we can mount it and replay the `efibootmgr` behavior on them, which would help doing `machine.set_efi_var("xxx"); machine.reboot();`, etc.


### Expected minimal API

- `machine.assert_cannot_boot(timeout=N)`: asserts NixOS has not booted for the N last seconds, can try to lookup errors on the console text (e.g. "cannot boot", "not found", etc.)
- `machine.set_efi_variable("key", "value")`: sets the currently-loaded EFI variable of the system — writes in $EFIVARS (VM state) *or* write in the guest memory (a QEMU monitor primitive to use here?), see https://rwmj.wordpress.com/2015/03/25/edit-uefi-varstores/ (boot in OVMF & use `setvar` is another solution at poweroff time)

### Additional context

This is in the context of SecureBoot automatic tests.

### Notify maintainers

@Synthetica9 (from the issues activity)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187920
