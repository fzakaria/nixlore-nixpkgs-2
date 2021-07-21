From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Wed, 21 Jul 2021 06:29:23 +0000
Message-ID: <130594.c883928439@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-883928439
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That essentially amounts to an invocation of xkbcomp which ends up doing what I want xkbcomp -I"$XKBDIR" "$XKBMAPFILE" "${DISPLAY%%.*}"

Changes to the layout done using `setxkbmap` or `xkbcomp` are lost if you unplug the keyboard or restart the X server.
There is no way to make them permanent: you must run the command with a timer or maybe by listening to udev events, which is quite complicated.

> Is there really not a way to do something equivalent by changing a configuration file somewhere?

No, there is no configuration file for XKB layouts: it's not something that can be changed at runtime.

The layouts are defined by the `xkeyboard_config` package and adding a new one requires editing a couple of files manually and then rebuilding the package.
Since most X11 programs are configured at build time with something like `--with-xkb-path=${xkeyboard_config}/share/X11/xkb`, overriding `xkeyboard_config` forces a huge recompilation. The `extraLayouts` module is already minimising the amount of recompilation by only replacing XKB in the programs that are actually involved in setting a layout, those I mentioned before.

To be fair, recently XKB added a mean to include a custom layout without rebuilding the package, but this is limited to a single `symbols` file and doesn't work for variants, which is the case of `hyper`. See https://github.com/NixOS/nixpkgs/issues/117657

I think it could be possible to point all X11 programs to `/etc/X11/xkb` and link the output of `xkeyboard_config` there. This would save all the recompilations, but it will likely break the desktop on non-NixOS system entirely.
