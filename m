From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 08:02:56 +0000
Message-ID: <260754.c2067949881@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2067949881
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RyanGibb Do you or anyone else know a way to create directly an sd image that could be `dd` onto the sd (or nvme ssd with https://github.com/worproject/rpi5-uefi v0.3)? I believe it should be possible with https://github.com/nix-community/nixos-generators/ but i don't understand that library well enough yet.

For RPi4 with UEFI firmware 1.36 (1.37 doesn't work) and you need to switch to a setting to use `devicetree` instead of `ACPI` in its setup.
https://gitlab.com/WizardUli/nixsauce
I'm using a separate SD card for the UEFI firmware so I don't have to change to devicetree from ACPI every time (I don't know how to do it programmatically yet) and dd the resulting image to an USB flash disk.

I guess it can be made to create RPi5 images quite easily.

Personal opinion: `nixos-generators` are needlessly complicated and unwieldy layer over an already needlessly complicated functions in `nixpkgs`.
