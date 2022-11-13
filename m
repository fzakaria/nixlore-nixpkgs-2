From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Librecomputer CC custom build
Date: Sun, 13 Nov 2022 23:00:25 +0000
Message-ID: <200863.c1312844959@nixpkgs.nixlore.dev>
In-Reply-To: <200863@nixpkgs.nixlore.dev>
References: <200863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200863#issuecomment-1312844959
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is what I somewhat understood from the U-Boot doc, but it may be unaccurate indeed.

Right, I now just searched through the upstream docs:

*“The Amlogic ARMv8 based SoCs uses a vendor variant of the Trusted Firmware-A boot architecture.”*

 - https://u-boot.readthedocs.io/en/latest/board/amlogic/pre-generated-fip.html?highlight=pre-generated%20fip

So, extrapolating in simpler terms for distro packaging: "up to and excluding U-Boot proper (BL33) the previous boot stages come as signed-and-verified binary blobs provided by the vendor". The wording in U-Boot's documentation is more geared toward U-Boot development.

> Not sure how to move forward with this change

The changes as implemented here are fine. They are idiomatic "amlogic blobs with mainline U-Boot".

> I would not mind doing with tow-boot though it's another new thing for me :)

It's not an *either* situation, but an *and* situation. We can move forward with the stock mainline U-Boot here without worry, *and* have a Tow-Boot build going too.
