From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Thu, 25 Feb 2021 14:14:16 +0000
Message-ID: <109639.c785925175@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#issuecomment-785925175
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bb2020 I am compiling the qmk cli tool too, but I am a bit confused.
> 
> If I am not wrong, QMK upstream recommends to use the QMK CLI to make all the tasks, such as download the C sources, compile and flash the firmware in the keyboard.
> 
> It compiles fine (just a Python package indeed) but I don't know the best way to use it in NixOS.

Yes, on a regular Linux distro you run `python3 -m pip install --user qmk`. It installs `qmk_cli` from `pypi` imperatively. And then running `qmk setup` installs build tools and clones the `qmk_firmware` repo. Obviously `qmk setup` is not suitable for NixOS. If we can have a working `qmk build`, it should be enough.

There is actually little need for `qmk_firmware` package. Because most people will override default layouts anyway. For this, a wrapper can be used [like this](https://releases.nixos.org/nix-dev/2016-April/020126.html). `keymap.c` can be pushed into the Nix store and then compiled along with `qmk_firmware`. However, sometimes updating QMK breaks some functionality. This is bad because it is hard to revert without proper keyboard. So clone your own `qmk_firmware` fork and then compile it with `qmk build` approach is much better.
