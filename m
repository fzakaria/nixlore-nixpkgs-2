From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Sat, 12 Mar 2022 23:31:11 +0000
Message-ID: <142848.c1065984155@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1065984155
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I downloaded the u-boot.bin file from this Hydra job: https://hydra.nixos.org/build/165287839 and put it onto the `FIRMWARE` partition of the SD card replacing the `u-boot-rpi3.bin` file.

This fixed the issue for me, thank you.

I only detected this issue when my Pi failed to boot. When I look at HDMI output it appears to be trying the NixOS generations in series until it started a TFTP server. Did the kernel update break all generations, or was my Pi quietly successfully booting an old generation until it fell off the list? I'm afraid it's the latter and that's a rather insidious problem.
