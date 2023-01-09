From: "avieth" <avieth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Mon, 09 Jan 2023 23:11:55 +0000
Message-ID: <123725.c1376468334@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1376468334
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @avieth If I already have a configured raspberry pi, is there a way to update it in place with this?

The typical update step from the README on the page I linked should work fine since it's just a typical `switch-to-configuration`
```
$ nix-build rpi4.nix --argstr hostName <your hostname> -A update -o update
$ nix-copy-closure --to <pi address> ./update
$ ssh <pi address> $(readlink update)
```
What's missing is the bootloader setup and it's a bit weird. You could build the initial image just like in the README
```
$ nix-build rpi4.nix --argstr hostName <your hostname> -A initial -o initial
```
and then mount the boot partition of the image
```
sudo mount -o loop,offset=$((16384*512)) ./sd-image/sd-image/nixos-sd-image-21.11pre-git-aarch64-linux.img <mount point>
```
and replace your existing Pi's boot with the contents of this. But also edit `cmdline.txt` to change the `root` and `rootfstype` parameters accordingly. It's set to use `PARTUUID=ffffffff-2` [and the sd-image is set to match](https://github.com/avieth/nixos-rpi/blob/master/rpi4.nix#L38) but that's probably not going to match your setup.
