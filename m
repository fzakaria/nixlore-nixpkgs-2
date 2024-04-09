From: "neurolag" <neurolag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm-with-bootloader` size + hang regression
Date: Tue, 09 Apr 2024 21:17:10 +0000
Message-ID: <240086.c2046066702@nixpkgs.nixlore.dev>
In-Reply-To: <240086@nixpkgs.nixlore.dev>
References: <240086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240086#issuecomment-2046066702
X-GitHub-Login: neurolag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I try to use `build-vm-with-bootloader`, with nothing but KDE Plasma 5 or KDE Plasma 6 enabled, I get an error saying `cptofs failed. diskSize might be too small for closure.` despite the fact that `make-disk-image` is invoked with `diskSize` set to `auto`:
https://github.com/NixOS/nixpkgs/blob/a76c4553d7e741e17f289224eda135423de0491d/nixos/modules/virtualisation/qemu-vm.nix#L296

This could be reproduced using my config:
https://git.nuth.ch/manuth/NixOSConfig/src/commit/889bdbe6979ff629f6d4185a521fda09d8308477 (commit `889bdbe6979ff629f6d4185a521fda09d8308477`)

Take note, that `nixos-rebuild build-vm` works while `nixos-rebuild build-vm-with-bootloader` does not.

Is that, by chance, related to this issue?

Edit:
I can, btw, confirm, that `nixos-22.11` works properly.
