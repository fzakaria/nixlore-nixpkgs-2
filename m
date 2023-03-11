From: "tstat" <tstat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 11 Mar 2023 18:53:19 +0000
Message-ID: <123725.c1464982552@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1464982552
X-GitHub-Login: tstat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firmware [does some manipulation](https://forums.raspberrypi.com/viewtopic.php?t=329799#p1974233) before passing the device tree to the kernel. The device tree in the raspberry pi kernel seems to expect this manipulation to happen, as the device tree in their fork isn't fully configured like the one in the mainline kernel. This is problematic since NixOS does not (by default) use the device tree provided by the firmware and instead supplies its own.

In this case I believe the problem is that the firmware configures the bluetooth flow control pins. I have fixed the bluetooth issue in the past by creating an overlay that mimics the firmware manipulation. Something like:
```
// Configure uart0 pins so that bluetooth works
/dts-v1/;
/plugin/;

/ {
    compatible = "brcm,bcm2835";

    fragment@0 {
        target = <&uart0_pins>;
        __overlay__ {
                brcm,pins = <30 31 32 33>;
                brcm,pull = <2 0 0 2>;
        };
    };
};
```
It is tedious and error prone to maintain these patches. So, more recently I have pursued using the device tree that the firmware provides (using u-boot's `CONFIG_OF_BOARD` option) rather than trying to mimic the manipulation. This approach has worked well for me.

I packaged up this approach [here](https://github.com/tstat/raspberry-pi-nix) and an example with working bluetooth can be found [here](https://github.com/tstat/raspberry-pi-nix-example).
