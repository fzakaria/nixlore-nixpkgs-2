From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 12:41:51 +0000
Message-ID: <260754.c2068030401@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2068030401
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah nice. Would it be possible for you to automate [your steps of the sd card partition preparations](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1908664693) into such an image?

So it shouldn't require any such preparation if you're just flashing an SD card image. My instructions were for using the generic aarch64 installer from a USB, booting into the Pi, and installing the UEFI bootloader and vendor specific kernel on the Pi itself.

> The way i understand this thread is that we have all the building blocks to let users build custom NixOS non-installer images that can be cloned onto an SD card and booted from.

Yep!

> So last step is to make it as convenient as the official Raspberry Pi installer for debian images. I can help with testing and extending the documentation at https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5

That sounds like a good idea to me. It looks like @WizardUli 's module adds the UEFI implementation to the SD image. https://gitlab.com/WizardUli/nixsauce/-/blob/main/lib/rpi-image.nix (U-boot would be preferable if and when it's upstreamed though I don't know the status of that). It should be possible to adapt this to put the NixOS installation and bootloader on the same image. 

> Regarding the cross-compiliation: Couldn't we use bin-fmt to build a native image without cross-compiling (albeit slower)?

No idea... would be interested in hearing if it works though!
