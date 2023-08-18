From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 18 Aug 2023 02:25:50 +0000
Message-ID: <123725.c1683239081@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1683239081
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on ZFS root and tried switching over to the [uefi firmware](https://github.com/pftf/RPi4) and grub with `kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` (6.1.45). I removed all references to nixos-hardware and all the `deviceTree` stuff from above, thinking that bluetooth might "just work", as this config seems pretty similar to what @pschyska [was using above](https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1232733323).

hci0 appears with `rfkill list` and is unblocked, but unfortunately I get `No default controller available` when I try to power on, and `btattach` just hangs. No difference with or without `dtparam=krnbt=on`.

I see the following in dmesg after `btattach`:

```
Bluetooth: hci1: command 0x0c03 tx timeout
Bluetooth: hci1: BCM: Reset failed (-110)
```

I also seem to only get 2 GPIO pins listed under `/dev/gpiochip0`, which seems weird:

```
$ sudo gpioinfo
gpiochip0 - 2 lines:
        line   0:      unnamed       unused  output  active-high
        line   1:      unnamed       unused  output  active-high
gpiochip1 - 3 lines:
        line   0:      unnamed       unused  output  active-high
        line   1:      unnamed       unused  output  active-high
        line   2:      unnamed       unused  output  active-high
```

Boot fails when I try to switch to the rpi kernel.
