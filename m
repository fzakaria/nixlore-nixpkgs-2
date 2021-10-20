From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: increase rpi kernel size patch
Date: Wed, 20 Oct 2021 01:06:37 +0000
Message-ID: <139825.c947222676@nixpkgs.nixlore.dev>
In-Reply-To: <139825@nixpkgs.nixlore.dev>
References: <139825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139825#issuecomment-947222676
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Platform firmware for ARM platforms are not handled through the generations lifecycle.

We still have an open question about how to provide a good user story for updating platform firmwares.

In your case, you would need to update U-Boot manually by:

 - Mounting the FAT32 partition at the beginning of the SD card
 - Backup its contents
 - Copy the new U-Boot binary
 - (possibly) updating the dtb files too

Think of U-Boot not as a bootloader (e.g. GRUB), but more like your BIOS or UEFI.
