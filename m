From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 10:17:28 +0000
Message-ID: <178345.c1205053816@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1205053816
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps getting weirder: while https://github.com/NixOS/nixpkgs/pull/185116 fixes the issue for me, I can also fix it another way: by removing `amdgpu` from `boot.initrd.kernelModules` (for example, by not importing the `lenovo-thinkpad-t14s-amd-gen1` module from nixos-hardware). I'm pretty sure I had tried that in June and it did not fix the issue at the time, but now it does.

Also, not including `amdgpu` in the initrd modules fixes *another* issue: about a second after the passphrase prompt appears, the screen seems to "reset" (with no change to the brightness level), and the framebuffer gets scrolled up a few lines while the prompt stays in the same place:

Screenshot
![](https://f.monade.li/haMmES.png)

Here's the [`systemd-analyze plot`](https://f.monade.li/Csmaui.svg) where you can see that "about a second after the passphrase prompt appears" seems to line up with the moment `sys-devices-pci0000:00-0000:00:08.1-0000:06:00.0-backlight-amdgpu_bl0.device` is detected/initialised/started (?).

This is all regardless of whether `initrd-udevadm-cleanup-db.service` is included.

Having `amdgpu` in `boot.initrd.availableKernelModules` behaves the same as when it's in `boot.initrd.kernelModules`.
