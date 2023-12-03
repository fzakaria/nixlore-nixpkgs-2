From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Sun, 03 Dec 2023 16:29:41 +0000
Message-ID: <243026.c1837531664@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1837531664
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking the [same steps as above](https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1837312247) but backing up then blowing away `/boot` prior to `nixos-install --install-bootloader` got me back to a booting system. Curiously, I forgot to re-populate the EFI partition with stuff from https://github.com/pftf/RPi4, so it would only boot with the rescue ISO also plugged in (but booted to the correct root somehow?) and this left a file named `ubootefi.var` in the otherwise empty EFI partition, which I've not seen before.

After it was booting, I repopulated the EFI files (from the backup -- so no changes), switched back to `canTouchEfiVariables`, and re-ran rebuild + `--install-bootloader`, and several reboots are now going smooth -- I'm live on 23.11.

Thanks to some solid input in [this thread](https://discourse.nixos.org/t/pi4-broken-on-23-11-uefi-zfs-root/36375/1), I think I'll give a shot to systemd-boot going forward.
