From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot from pkgsMusl does not boot
Date: Sun, 16 Oct 2022 10:29:29 +0000
Message-ID: <196261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196261
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-boot efi binary produced by pkgsMusl.systemd does not boot.

This is particularly evil, because it is a runtime failure (pkgsMusl.systemd builds fine) and it occurs before the nixos generation selection, so effectively it will brick the installation. Also the BOOTX64.EFI is only update on a systemd version change, not every time the file changes. So users might think they have successfully booted with one systemd-boot, but actually it was not copied over to the boot partition because the existing file there was already from the same systemd version.

A.k.a. we should fix pkgsMusl.nixosTests.systemd-boot.basic

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196261
