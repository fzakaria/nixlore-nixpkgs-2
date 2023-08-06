From: "ctorgalson" <ctorgalson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disk encryption password not accepted after clean install on UEFI machine
Date: Sun, 06 Aug 2023 15:16:43 +0000
Message-ID: <247530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247530
X-GitHub-Login: ctorgalson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing Nixos with disk encryption enabled on an EFI-bootable machine, no disk decryption password is recognized making it impossible to reach the login screen.

Installing on the same machine with legacy booting enabled works perfectly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure bios to boot from EFI, disabling legacy boot options
2. Install
3. Reboot when install completes

### Expected behavior
- disk decryption should work,
- the desktop login screen should be reachable

### Screenshots
Sorry, no screenshots--it's after the installer, and before logging in.

### Additional context
I've found two variants:

1. When trying to boot with SGX *disabled*, one of the first things to appear on the screen is `SGX disabled by BIOS`. That's followed by the expected disk-decryption dialogue, but the (correct) password fails with the error `No key available for this passphrase`,
2. When trying to boot with SGX *enabled*, the only thing to appear on the screen is `EFI stub: loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path`. The boot hangs there.

I let the installer handle the partitioning.

### Notify maintainers
Sorry, I can't find this list.

### Metadata
Can't reach any operable system in this case.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247530
