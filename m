From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Fri, 07 May 2021 20:57:58 +0000
Message-ID: <121834.c834775100@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834775100
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does that mean that in the future i would download this image, iron it over a usb stick and boot the pi from it, then configure it with the rpi4 kernel and that's it (or alternatively build my own image which is the default aarch64 image but with rpi4 kernel)?
> 
> My understanding is that you'd need to include a few profiles. I'll document that as I write a tutorial for https://nix.dev

**This is becoming a bit off-topic for this thread, but here goes, strap yourself in, we're doing a quick fly by.**

It all depends on the exact boot configuration you intend to use. The Raspberry Pi family of hardware is the more convoluted in the "supported" set of hardware.

Three main ways to boot:

 - Raspberry Pi specific boot chain ("config.txt" direct kernel boot)
 - U-Boot with distroboot *(default)*
 - Tianocore UEFI

For U-Boot, with NixOS, there are two main ways:

 - Unmanaged "opaque firmware" *(default)*
 - Managed through configuration

Using the generic image (and the current Raspberry Pi 4 image configuration) assumes you're using an unmanaged U-Boot. This is important because it is the most equivalent boot chain, comparing to other ARM targets supported.

Now this is only considering the *initial boot firmware* and *boot scheme*.

The Raspberry Pi ecosystem is vibrant and full of "exciting" things. Mind the scare quotes. This is because the "exciting" hardware generally assumes you're using the *vendor kernel*, the kernel form from the Raspberry Pi foundation. Generally, "ecosystem things" won't work with the mainline kernel because of differences in the hardware support and device tree (a bit wrongly worded, but close enough).

So if you intend to use "ecosystem things", you have to use the Raspberry Pi foundation's kernel.

I will not be describing the *software only* differences, but hit up @cleverca22 on IRC for a deep dive of the different rendering stacks and how they stack up (heh) against each others. Because yes, the vendor kernel will differ here, compared to the mainline kernel.

If using "ecosystem things", using U-Boot may not work exactly as expected. That is because U-Boot in the "distro boot" *boot scheme* will load a fresh *device tree binary* file (`.dtb`), undoing any `dtoverlay` configuration you might have dont in `config.txt`. In theory there is a NixOS option that should be handling that, but I've not yet dealt with any of this, as I have been solely concerned about the generic mainline support, which is the only one we should strive to achieve.

What was that that about *managed* vs. *unmanaged* U-Boot? Oh, good thing you remembered to ask!

*Managed* U-Boot is the scheme that is usable **only** with the Raspberry Pi family of hardware, where the NixOS system build will replace the *initial boot firmware* in use by the board on system rebuilds. On a gut feeling this doesn't sound like it's an issue. After all, GRUB is managed, `systemd-boot` is too. Why would U-Boot differ? U-Boot differs here because U-Boot is **both** a *firmware* and a *bootloader*. It acts as a firmware because it serves to initialize some of the hardware and generally hands off to either a bootloader or an operating system, like a BIOS or UEFI implementation. It **also** acts as a *bootloader*, since it has intrinsic knowledge about booting a Linux system.

My opinion is that you should ask yourself "should the declarative generations-based operating system manage the BIOS of my computer?" My opinion is no. This is because you cannot easily go back to the previous working BIOS if it fails to update it. Just like on basically any other computer, let an out of band system manage it. In an ideal scenario, U-Boot would be managed using something like `fwupd` or any other standard "firmware update process".

I hope this answers some questions. I hope I didn't overwhelm you all too much!

Anyway, thank you for coming to my ted talk.
