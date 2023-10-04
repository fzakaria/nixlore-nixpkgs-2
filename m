From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Wed, 04 Oct 2023 03:16:47 +0000
Message-ID: <258667.r1656594086@nixpkgs.nixlore.dev>
In-Reply-To: <258667@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#pullrequestreview-1656594086
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is a missing `--replace` for `/sbin/modprobe` in indilib/lib/udev/rules.d/80-dbk21-camera.rules. It currently looks like this:
```udev
ATTRS{idVendor}=="199e", ATTRS{idProduct}=="8101",  RUN+="/sbin/modprobe -b uvcvideo", RUN+="/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh -c 'echo 199e 8101 > /sys/bus/usb/drivers/uvcvideo/new_id'"
ATTRS{idVendor}=="199e", ATTRS{idProduct}=="8207",  RUN+="/sbin/modprobe -b uvcvideo", RUN+="/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/sh -c 'echo 199e 8207 > /sys/bus/usb/drivers/uvcvideo/new_id'"
```
Result of `nixpkgs-review pr 258667` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- indi-full
- indilib
- kstars
- phd2
- stellarium
