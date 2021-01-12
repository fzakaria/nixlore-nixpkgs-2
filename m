From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Tue, 12 Jan 2021 17:32:43 +0000
Message-ID: <97064.c758818947@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-758818947
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that on my RPi 3B (nonplussed I believe), the patch by @petabyteboy as built into the firmware partition of [this image](https://hydra.nixos.org/build/134993104/download/1/nixos-sd-image-21.03pre263065.bab15d6bcd1-aarch64-linux.img.zst) permits me to load kernel 5.9.16 whereas before I would have the OP symptoms of hanging at "Starting Kernel..." and no system services starting.

I am confused though. "Starting Kernel..." is output by syslinux, which is started by u-boot. At the point of issue, control has transferred to syslinux. Isn't the kernel loaded by u-boot a sort of mini-kernel that is independent of the system kernel? Or is there a leaky abstraction that I don't fully understand?

Once I better understand this, I'm happy to update the comments in `rpi.h` and message the u-boot mailing list. Thanks!
