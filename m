From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 21:30:37 +0000
Message-ID: <123725.c1287924785@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287924785
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few different options. For best reproducing my setup, you should do something like this:

```
git clone https://github.com/Majiir/btpi
cd btpi
nix build '.#btpi-sd'
ls result/sd-image
```

Then, you can write that image to an SD card, boot the Pi, and log in with `test`/`test`.

The SD image will create a `config.txt` that contains `dtparam=krnbt=on`, but that can be manually removed by mounting the firmware partition (`mount /dev/disk/by-label/FIRMWARE`) and editing `/boot/firmware/config.txt`. It shouldn't make a difference to the test (except that, y'know, Bluetooth might just work when you boot up).

If you do all that, you won't have anything in `/etc/nixos`. You can clone the repo to the Pi and `nixos-rebuild switch --flake '.#btpi'` there, or you can remotely deploy from another machine with `--target-host`.

My thinking is that by using a flake and building the whole SD image, we ideally get the exact same setup, and Bluetooth _should_ fail for you with that setup. If it does, you could try taking your existing, working system (after taking a backup!) and deploy the minimal flake with `nixos-rebuild`. The results will be interesting! Thank you for taking the time to test this out.

Meanwhile, I will see if I can replicate your install steps.
