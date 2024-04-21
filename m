From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 12:23:42 +0000
Message-ID: <260754.c2068025206@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2068025206
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed it is. Nixpkgs [contains](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix) a NixOS module to create an SD image. It looks like nixos-generators [uses](https://github.com/nix-community/nixos-generators/blob/master/formats/sd-aarch64.nix) this under the hood. See an example [here](https://github.com/RyanGibb/nixos/blob/master/hosts/shrew/sd-image.nix), though I don't think I ever got it working due to cross compilation issues [NixOS/aarch64-build-box#182](https://github.com/NixOS/aarch64-build-box/pull/182)

Ah nice. Would it be possible for you to automate [your steps of the sd card partition preparations](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1908664693) into such an image?
The way i understand this thread is that we have all the building blocks to let users build custom NixOS non-installer images that can be cloned onto an SD card and booted from. So last step is to make it as convenient as the official Raspberry Pi installer for debian images, probably along the lines of @WizardUli setup https://gitlab.com/WizardUli/nixsauce/-/blob/main/lib/rpi-image.nix?ref_type=heads. I can help with testing and extending the documentation at https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5

Regarding the cross-compiliation: Couldn't we use bin-fmt to build a native image without cross-compiling (albeit slower)?
