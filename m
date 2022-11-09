From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 12:43:06 +0000
Message-ID: <184833.c1308695159@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#issuecomment-1308695159
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr, thanks for your review!

> I have been also looking into this recently. My use case is a Surface Go 2 tablet, which is lacking the UEFI driver of an on-screen keyboard and therefore I can't decrypt the tablet's disk without connecting a keyboard at boot time.

I'm glad to hear others are keen on this functionality gap!

> Another project I had in mind for implementing this (on-screen keyboard for LUKS decrypting on stage 1) is unl0kr: https://gitlab.com/cherrypicker/unl0kr

I had considered unl0kr, but decided against it on the basis that it's not yet ready, it's not clear if/when it'll be ready, and it's currently only packaged in postmarketOS master: https://repology.org/project/unl0kr/versions.

> My current struggle is its libinput dependency. I have it already built and packaged inside stage 1, but it appears that I can't use any input device (keyboard, pointer or multitouch) to control it. On normal NixOS (stage 2) it works as intended, though. Maybe I'm just missing a kernel module? man_shrugging

To determine whether you're missing a kernel module, consider copypasting all modules from `lsmod` (when fully booted) into `availableKernelModules`. It's not a good long term solution, but can help check if that's the issue.
