From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Fri, 30 Jul 2021 07:24:25 +0000
Message-ID: <130594.c889689223@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-889689223
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming that the need for "recompilation" is not because the binaries are actually subtantively in any way different, just that they need to be pointed at different directories.

Yes,  the problem is that the path is hardcoded into the program once built and can't be easily changed.

> I suppose that when you're not in NixOS land you can just go edit /share/X11/xkb manually so perhaps upstream does not see it as much of an issue for that reason?

Well, actually it's pretty inconvenient on other distros too: you must have root access and your changes are likely overwritten in a major system update. I think people editing their keyboard layouts are just not that common for the X developers to spend time simplifying this workflow.

> Seems like it should be possible then to have a "special" version of the X11 programs (which is still available in the Nix cache), just for the purposes of NixOS.

An idea could be to patch the necessary programs (xkbcomp, xserver, etc.) to look for a particular directory first, say /etc/X11/nixos-xkb, and fallback to the hardcoded /nix/store/...-xkeyboard-config otherwise. This should make sure the programs continue to work outside of NixOS.
