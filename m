From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 08:51:23 +0000
Message-ID: <178345.c1204960108@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204960108
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/var` is obviously `requiredForBoot`, thus it should be mounted in initrd, in that way it is *possible* to restore backlight in the initrd, but considering `/var` is actually mounted under `/sysroot/var`, this won't work in practice. So I believe the correct way is to restore backlight after switching root. Meanwhile `99-systemd.rules` and `systemd-backlight@.service` does not, and do not need to exist in the initrd, there's no attempt to restore the backlight back in the initrd, the issue is systemd (or udev) does not reevaluate the rules after switching root to determine that it is now the time to do so. Despite that there's little information out there about `state serialization`, the practice systemd do to pass information from initrd to itself after switching root, I think it might contains information about special units such as `sys-devices-pci0000:00-0000:00:02.0-drm-card1-card1\\x2deDP\\x2d1-intel_backlight.device`, which tricks udevd to believe that the rules on these devices has already been evaluated in the initrd, thus refusing to reevaluate.
