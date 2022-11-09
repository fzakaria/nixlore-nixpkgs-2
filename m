From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 09:03:24 +0000
Message-ID: <184833.r1173561186@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#pullrequestreview-1173561186
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been also looking into this recently. My use case is a Surface Go 2 tablet, which is lacking the UEFI driver of an on-screen keyboard and therefore I can't decrypt the tablet's disk without connecting a keyboard at boot time.

@tomfitzhenry you've reached further from where I got, I was blocked on copying the Mesa drivers to the initrd image. I am still concerned about the initrd size, my tablet's boot partition is a small one.

Another project I had in mind for implementing this (on-screen keyboard for LUKS decrypting on stage 1) is unl0kr: https://gitlab.com/cherrypicker/unl0kr

* This is going to replace osk-sdl in postmarketOS, so maybe it's a better candidate for maintaining it on NixOS.
* It focuses just on inputting passwords, so the cryptsetup dependency is gone.
* It also uses LVGL instead of SDL, so it should lead to smaller initrd sizes. Mesa drivers are not even needed.
* My current struggle is its libinput dependency. I have it already built and packaged inside stage 1, but it appears that I can't use any input device (keyboard, pointer or multitouch) to control it. On normal NixOS (stage 2) it works as intended, though. Maybe I'm just missing a kernel module? :man_shrugging:
