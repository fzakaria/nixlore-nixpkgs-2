From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Sun, 02 Aug 2020 15:16:44 +0000
Message-ID: <94375.c667686747@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667686747
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji, I agree with you on the principle flexibility, and I'm not expecting things to work out of the box. Perhaps I didn't explain this well. I expect users to have to write a `~/.xinitrc`.

It's just that the `startx` script provided by the `xinitrc` package is not properly maintained and thus broken. They [don't know why](https://gitlab.freedesktop.org/xorg/app/xinit/-/issues/9) e.g. the line `unset DBUS_SESSION_BUS_ADDRESS` was originally introduced in the `startx` script, which breaks many things. There are other similar issues too.

I think avoiding to patch packages is a good policy, I also prefer these to be as close as possible to upstream. But the `xinit` package is a bit of an exception where patching may be required. It's not actively maintained and the few distributions where many users run `startx` instead of a display manager apply a series of patches to the `startx` script so that it's functioning properly:

- Arch applies [3 patches](https://github.com/archlinux/svntogit-packages/tree/packages/xorg-xinit/trunk) to fix cookie creation and avoid unsetting DBUS global variable

- Debian applies some [similar patches](https://salsa.debian.org/xorg-team/app/xinit/-/tree/debian-unstable/debian/patches)

Aside from this, Nix does not seem to be sourcing systemd scripts `share/factory/etc/X11/xinit/xinitrc.d/50-systemd-user.sh` correctly. The other distributions do without any code as the script is placed in `xinitrc.d` when `xinit` package is installed.

Hence, a `~/.xinitrc` that works in another systemd-based distribution like Arch won't work in NixOS without lots of modifications. If users want to override some behavior, they can always write their own `startx`, but I think the `startx` provided by a distribution should not be broken.
