From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Mon, 11 Jan 2021 23:01:50 +0000
Message-ID: <104609.c758278876@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-758278876
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are not getting any system services and the NIC lights are not coming on, you might be you're running into the 5.7 kernel-too-big issue. See #97064 and try `boot.kernelPackages = pkgs.linuxPackages_5_4` to use 5.4.

I needed to set 
```
  boot.kernelParams = [
    "console=tty0,115200n8"
  ];
```
to _sometimes_ get more verbose boot output over HDMI. I frequently get `bcm2835-power: Timeout waiting for grafx power OK` in the journal, and I think that breaks it. More info for that here: https://github.com/raspberrypi/linux/issues/3046 and fix applied to the kernel: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?id=e7b7daeb48e0bf5d8412d77f11069750ee7032bb I haven't verified but that kernel commit should be in 5.7 but not 5.4.
