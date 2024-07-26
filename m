From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Fri, 26 Jul 2024 17:27:32 +0000
Message-ID: <162435.c2253183878@nixpkgs.nixlore.dev>
In-Reply-To: <162435@nixpkgs.nixlore.dev>
References: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435#issuecomment-2253183878
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this today too, on a CM4 - manually building `pkgs.pkgsCross.aarch64-multiplatform.ubootRaspberryPi4_64bit`, and then copying the `u-boot.bin` from there to `u-boot-rpi4.bin` on the FAT partition did the trick for me.

I don't think there's much we can do to fix old versions of sdcards. technically that "firmware" partition is not touched by NixOS, and only created when creating a new image.
