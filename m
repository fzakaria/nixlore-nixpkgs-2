From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 16:19:41 +0000
Message-ID: <123725.c1287838986@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287838986
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No such luck! I tried using the same `nixpkgs` commit, the same NixOS config, and the same `config.txt` contents. The behavior is the same every time: `btattach` runs, and `rfkill` shows a device:

```
$ rfkill
ID TYPE      DEVICE      SOFT      HARD
 0 bluetooth hci0   unblocked unblocked
```

but still no working Bluetooth:

```
$ bluetoothctl power on
No default controller available
```

`dmesg` reports:

```
[  204.090325] uart-pl011 fe201000.serial: no DMA platform data
[  204.116448] Bluetooth: HCI UART driver ver 2.3
[  204.120994] Bluetooth: HCI UART protocol H4 registered
[  204.126231] Bluetooth: HCI UART protocol BCSP registered
[  204.131728] Bluetooth: HCI UART protocol LL registered
[  204.137010] Bluetooth: HCI UART protocol Three-wire (H5) registered
[  204.143629] Bluetooth: HCI UART protocol Broadcom registered
[  204.149465] Bluetooth: HCI UART protocol QCA registered
[  204.317159] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[  204.322579] Bluetooth: BNEP filters: protocol multicast
[  204.328044] Bluetooth: BNEP socket layer initialized
[  206.174626] Bluetooth: hci0: command 0x0c03 tx timeout
[  214.238705] Bluetooth: hci0: BCM: Reset failed (-110)
```

In all of my testing, the only thing that works is switching to the default kernel instead of `linuxPackages_rpi4`. But the issue isn't the Raspberry Pi kernel itself, because that kernel works with both manual attachment and `krnbt` on other distros.

I put together a minimal-ish system flake for testing this: https://github.com/Majiir/btpi You can build an SD image with `nix build --flake '.#btpi-sd`, or you can rebuild an existing system with `nixos-rebuild --flake '.#btpi'`.

@ChanceHarrison Would you be willing to build a fresh SD image and give that a try? If it works, then that narrows the issue down to hardware or firmware. If it doesn't, then maybe you can make adjustments or offer an alternative flake that does work.

**[EDIT]** Just to rule out this one device being the problem, I tested the `btattach` method on a Raspberry Pi Compute Module 4 with a similar config, and I'm seeing the same issue.
