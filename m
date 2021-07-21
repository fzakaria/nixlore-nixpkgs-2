From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Wed, 21 Jul 2021 02:28:06 +0000
Message-ID: <130594.c883837093@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-883837093
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's expected: unfortunately It's not possible to install an arbitrary layout without at least recompiling these packages: `setxkbmap`, `xkbcomp`, `xorgserver`.

Why do they need to be recompiled though. The current solution that I use is to use this script:
https://github.com/IvanMalison/dotfiles/blob/bb080a73179eb7d645dc068317fa4ea122475de6/dotfiles/lib/bin/load_xkb_map.sh

together with the symbols and keymaps files here: https://github.com/IvanMalison/dotfiles/tree/master/dotfiles/xkb

That essentially amounts to an invocation of xkbcomp which ends up doing what I want `xkbcomp -I"$XKBDIR" "$XKBMAPFILE" "${DISPLAY%%.*}"`

Is there really not a way to do something equivalent by changing a configuration file somewhere?

> How did you test it? I built a VM with this configuration and pressing right alt in xev shows correctly the key is sending Hyper_R.

Yeah, so the change does work, I just wasn't paying attention and wanted an rwin change (not an ralt change), which is what your example configuration provided. When I switched it to be an rwin change it worked as expected.
