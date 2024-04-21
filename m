From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 13:15:26 +0000
Message-ID: <260754.c2068039841@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2068039841
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds like a good idea to me. It looks like @WizardUli 's module adds the UEFI implementation to the SD image. https://gitlab.com/WizardUli/nixsauce/-/blob/main/lib/rpi-image.nix (U-boot would be preferable if and when it's upstreamed though I don't know the status of that). It should be possible to adapt this to put the NixOS installation and bootloader on the same image.

@RyanGibb Nice. I would like to summarize the current state already in the Wiki. Maybe you can help me answer a few questions:
The original Raspberry Debian based SD card image has a custom boot loader on a separate partition mounted as `/boot/firmware` that loads the kernel (and rest of the system) but doesn't support UEFI.
The current setup uses an "EDK2" boot loader that supports UEFI  instead in that `/boot` partition. Here we could also place U-boot. 
Why do we need UEFI at all and can't we reuse the standard pi boot loader? 
What advantages has U-boot? 
Where does the bootloader systemd-boot suggested by @leo60228 in https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1912908878 fit in? Is that another boot-stage after this UEFI bootloader and does this systemd-boot live in the `/nix` partition then?
Are all these boot loaders able to boot headless? I for example have no external monitor and couldn't click or type anything outside an ssh connection. With the custom pi boot loader all boot settings are easily editable via `sudo rpi-eeprom-config --edit` or `sudo nano /boot/firmware/config.txt`.
