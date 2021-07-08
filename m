From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 08 Jul 2021 21:11:40 +0000
Message-ID: <119856.c876748629@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-876748629
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zhaofengli in theory yes. In practice last I tried our systemd-boot tooling failed on AArch64.

I tried and it worked fine, though I ran `bootctl install` instead of `NIXOS_INSTALL_BOOTLOADER=1`. Can't reboot right now but I'd guess the normal way should also work.

> Though what should be done, instead or in addition, is fix the GRUB issue. It goes a bit more deeply than that specific warning/error. Serial vs. graphical GRUB are not working correctly with the current configuration, and I haven't looked at the actual underlying issue.

I think it's fixable by simply removing `insmod efi_uga` from `nixos/modules/system/boot/loader/grub/install-grub.pl` for aarch64 and other platforms on which it isn't built. UGA was removed in UEFI in favor of GOP, but it's still in use on EFI 1.x platforms (e.g., some Apple devices).
