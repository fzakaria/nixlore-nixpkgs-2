From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Wed, 03 Feb 2021 09:51:52 +0000
Message-ID: <111012.c772379672@nixpkgs.nixlore.dev>
In-Reply-To: <111012@nixpkgs.nixlore.dev>
References: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012#issuecomment-772379672
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #79370 `hardware.deviceTree` is no longer rPi specific and also targets mainline kernel and overlays that apply to it.

If you need to use rPi specific overlay from `pkgs.raspberrypifw` you need to apply it to rPi foundation kernel - `pkgs.linuxPackages_rpiX`. This has its own pitfalls ( #99378, https://discourse.nixos.org/t/cross-compiling-problem-with-devicetree-on-armv6/9254) and your best bet is probably using `boot.loader.raspberryPi` which again is rPi specific and handles `dtoverlay` and `dtparam` in `config.txt`.

There's no such functionality (applying overlays on boot) for `uboot` bootloader which is the reason for applying overlays using `hardware.deviceTree` - `uboot` then gets devicetree that has the overlay applied during build.

If you want to play with this you can also try porting the overlay to mainline kernel, instead of `dtparam` you can use Nix to template the overlay.
