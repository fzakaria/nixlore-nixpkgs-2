From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 02 Aug 2023 23:55:16 +0000
Message-ID: <123725.c1663108728@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1663108728
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been tinkering with this for the past few days. I'm using the rpi kernel (via nixos-hardware) on my Pi 4, in large part so I have access to `/dev/gpiomem` for some GPIO home automation stuff.

For my Pi4, which uses the `nixos-hardware` pi4 module (which sets the kernel to `linuxPackages_rpi4`), I did **not** have luck with:

- `dtparam=krnbt=on`, alone or in combination with...
- a custom uboot using `CONFIG_OF_BOARD`

I did have to use:
- the `btattach` systemd service as shown above and at <https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_3#Bluetooth>
- `hardware.bluetooth.enable = true;`
- the scary-looking `deviceTree` overlays and filters from above

I would rather be using the mainline kernel, but then I don't know how to get `/dev/gpiomem`, so this config seems workable for now.
