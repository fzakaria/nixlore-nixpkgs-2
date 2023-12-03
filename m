From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sun, 03 Dec 2023 14:30:15 +0000
Message-ID: <123725.c1837500152@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1837500152
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel bad that I never followed up above. My Pi4 has been running fairly well for the last several months with the following setup, which provided functional GPIO and bluetooth

- NixOS following `nixpkgs/release-23.05`
- ZFS root with a ZFS boot partition (with `compatibility=grub2`)
- UEFI provided by https://github.com/pftf/RPi4
- `kernelPackages = pkgs.linuxKernel.packages.linux_rpi4;`
- `hardware.bluetooth.enable = true;`
- `dtparam=krnbt=on` is **not** set

Unfortunately I updated to 23.11 a few days ago and bluetooth is gone again.

EDIT: Bluetooth is working again on 23.11, I think the issue was with my UEFI setup, after reconfiguring that and a reboot I'm back in business.
