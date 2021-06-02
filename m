From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 02 Jun 2021 13:18:05 +0000
Message-ID: <125354.c853020059@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-853020059
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking at the files inside the directories pointed to by ``FDTDIR`` in ``extlinux.conf`` using ``fdtdump``.

On 21.05, I don't get an entry for ``rpi-poe-fan``.
On the previous 20.09 generations where it was working, the entry is present (in all the files AFAICT):
```
    rpi-poe-fan@0 {
        phandle = <0x00000072>;
        status = "okay";
        cooling-levels = <0x00000000 0x0000001f 0x0000003f 0x00000096 0x000000ff>;
        #cooling-cells = <0x00000002>;
        cooling-max-state = <0x00000004>;
        cooling-min-state = <0x00000000>;
        firmware = <0x00000007>;
        compatible = "raspberrypi,rpi-poe-fan";
    };
```
So this just looks like an issue with overlay application in NixOS.
