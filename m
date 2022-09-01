From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Thu, 01 Sep 2022 03:47:40 +0000
Message-ID: <123725.c1233702073@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1233702073
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @pschyska. I tried pieces of your config, and I narrowed the issue down to, believe it or not, the kernel: `linuxPackages` works fine, but `linuxPackages_rpi` does not.

(Also, I'm using `sd-image-aarch64.nix` as a base, so I had to set `kernelParams = lib.mkForce [ "console=ttyS0,115200n8" "console=tty0" ]` in order to remove the default `console=ttyAMA0,115200n8` parameter.)

I don't think the issue is in the kernel itself, since I had bluetooth working when running the same kernel version on Raspberry Pi OS. I'll run some more experiments to verify one way or the other.
