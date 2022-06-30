From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Thu, 30 Jun 2022 20:14:43 +0000
Message-ID: <112677.c1171634076@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-1171634076
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How else should you boot then?

The *platform firmware* (stock U-Boot) is already present in the SD images. This module is not used to build the SD images. Deleting this whole set of option wouldn't break any correctly configured AArch64 Raspberry Pi system installed since ~19.09. One issue though is that end-users (through documentation lack/faults) may have misconfigured modern systems.

The correct bootloader configuration to use is [`boot.loader.generic-extlinux-compatible`](https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=boot.loader.generic-extlinux-compatible). The FAT32 partition at the start of the SD image *should be ignored entirely*, treated as if it was an opaque blob. Do not mount it. Do not modify it (except to modify the `config.txt` file, which should be seen as changing BIOS options).
