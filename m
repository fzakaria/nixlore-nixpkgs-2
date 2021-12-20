From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS install iso: allow to boot system from grub menu
Date: Mon, 20 Dec 2021 05:59:40 +0000
Message-ID: <151372.c997620605@nixpkgs.nixlore.dev>
In-Reply-To: <151372@nixpkgs.nixlore.dev>
References: <151372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151372#issuecomment-997620605
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be trivial to impliment BIOS-mode menu options for reboot / poweroff / boot-next-device. The poweroff.c32, chain.c32, and reboot.c32 executables are already present in isolinux, just need to add the menu items to run them.

The EFI menu is GRUB, and the menu already has a Shutdown option, but im not sure about how to achieve the reboot or boot-next-device capabilities. I believe BIOS-mode grub has "reboot" and "exit" commands for these functions, but EFI-mode GRUB doesn't seem to.
