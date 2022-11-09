From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:49:28 +0000
Message-ID: <184833.c1308702031@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#issuecomment-1308702031
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco, thanks for your review!

> This appears to only add support for qemu's graphics, and so wouldn't work on almost any hardware without further changes to include graphics drivers (and firmware) in stage 1.

This works on my x86_64 desktop, but perhaps there's some other config that is being relied on?

> Also, I agree with @samueldr. I think it is a big ask to require functional hardware accelerated graphics in stage 1. We have enough trouble with that in stage 2 as it is. I think it would be extremely difficult to make this reliably usable on a wide variety of hardware.

osk-sdl is packaged for AUR, Debian/Ubuntu and PostmarketOS, and I see there are disparate devices supported. To support that in NixOS, users could contribute improvements to nixpkgs or nixos-hardware, in the same way we do for other hardware-specific config. Regardless, osk-sdl acts as just one opt-in password agent, amongst possibly many (TPM2, FIDO, console, etc.)
