From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 02 Jun 2021 23:25:47 +0000
Message-ID: <125354.c853446343@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-853446343
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't - this package contains important files for correct Rasberry Pi hardware support.

I couldn't get things to work on Raspberry Pi 3 by tweaking the ``compatible`` strings or the compatibility detection code - with the new code there would always be some conflicting DTB files that would cause some problem at build or at boot time. It did work on Raspberry Pi 4.

If anyone comes here trying to get their PoE fan (or other DTB hardware) to work on a Raspberry Pi 3, this workaround will do it: https://git.m-labs.hk/M-Labs/it-infra/commit/8924e769f0b4ca9c701ea0ced27203a962051d0f
