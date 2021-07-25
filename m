From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Sun, 25 Jul 2021 19:25:27 +0000
Message-ID: <130594.c886246646@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-886246646
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Okay, I understand what you are saying, but this seems insanely stupid to me. It seems like it should be possible to configure the packages to point them at a different xkeyboardconfig without recompiling them.

I'm assuming that the need for "recompilation" is not because the binaries are actually subtantively in any way different, just that they need to be pointed at different directories.

I suppose that when you're not in NixOS land you can just go edit /share/X11/xkb manually so perhaps upstream does not see it as much of an issue for that reason?




> I think it could be possible to point all X11 programs to `/etc/X11/xkb` and link the output of `xkeyboard_config` there. This would save all the recompilations, but it will likely break the desktop on non-NixOS system entirely.

Seems like it should be possible then to have a "special" version of the X11 programs (which is still available in the Nix cache), just for the purposes of NixOS.
