From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 00:53:13 +0000
Message-ID: <123725.c1287563755@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287563755
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir Thanks for the mention of `krnbt`; I didn't know it existed.

I have `btattach` and NixOS with the Raspberry Pi kernel working. Funny enough, I can't boot with the default kernel.

Here is what works for me.

configuration.nix
```
boot.kernelParams = [
  "8250.nr_uarts=1"
  "console=ttyS0,115200"
  "console=tty1"
];
boot.kernelPackages = pkgs.linuxPackages_rpi4;

hardware.bluetooth.enable = true;
```
(I think those are the only relevant lines)

config.txt
```
[pi4]
kernel=Tow-Boot.noenv.rpi4.bin
enable_gic=1
armstub=armstub8-gic.bin
disable_overscan=1

[all]
arm_64bit=1
enable_uart=1
avoid_warnings=1
```

`nix-info -m`
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.11 (Raccoon), 22.11pre418904.db25c4da285`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Perhaps that can help you narrow down what isn't working for you? Happy to provide any extra information.
