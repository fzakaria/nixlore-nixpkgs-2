From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale not found at init
Date: Thu, 08 Sep 2022 08:42:52 +0000
Message-ID: <188998.c1240412672@nixpkgs.nixlore.dev>
In-Reply-To: <188998@nixpkgs.nixlore.dev>
References: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998#issuecomment-1240412672
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `console.keyMap = us` and `i18n.defaultLocale = en_US.UTF-8`, which is the same as defaults. Even removing this completely didn't help and I am still seeing this issue.

It also affects recovery from hibernation on one of my machines that does not support suspend. Grub asks for password, everything recovers, but when I get back to normal work, Xorg suddenly crashes and TTY starts showing `nixos` instead of the hostname and I am not able to login.

Next time I boot, I can see there is a new generation in Grub that I have not created! It looks like the system gets restored from suspend, and then realizes something is not quite right (broken init vs async systemd startup?) and then reverts to some bare-bone failsafe whatever.

No idea if this is related, but the only error I am seeing is this init/locale issue. Is anyone else having the same problem here?

My boot partition is encrypted using LUKS (hence booting with Grub and not systemd-boot) and all is ZFS.

Booting an older generation helps ofc.
