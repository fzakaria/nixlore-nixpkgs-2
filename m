From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Wed, 04 Sep 2024 18:48:31 +0000
Message-ID: <249364.c2329752759@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2329752759
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me (and I might be wrong here) that the espanso worker subcommand is an internal command

You're likely correct, I only know about it from months worth of digging to figure out https://github.com/NixOS/nixpkgs/issues/247162 / https://github.com/espanso/espanso/pull/1946

> This means that the espanso team could remove/change/substitute/rename/… that subcommand any time

True, but the nix input won't change until we change it. I've been trying to help the espanso team here and there; there's been talk about a big-ish refactor of the GUI to remove the wx dependency, but I haven't heard of any immediate plans for a major refactoring of the backend. (EDIT: [espanso roadmap](https://github.com/orgs/espanso/projects/1))

> automatically restarting the worker if the configuration changed

Good point, I need to double check this. Requiring manual reload to pick up config changes would be a bit of a bummer (since they've already done the work to make this smoother).

The systemd unit should be automatically restarting on failure, which might obviate the need for some of their checks.

> Even if it works now, it might break future features if some internals change.

That's of course possible, though I'm not sure what approach could prevent upstream changes from breaking the always-unconventional nix way.

--------------------------------------------------------------------------------

I also wonder why they're using ffi to get the executable path: https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso-info/src/x11/native.cpp#L138

as opposed to [`current_exe`](https://doc.rust-lang.org/std/env/fn.current_exe.html)

Actually, nevermind: https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/path/linux.rs#L71

Looks like we might be able to spoof the executable path with `APPIMAGE`: https://github.com/espanso/espanso/blob/fd9a7dd4f2afccaeb61623286b1230c0df0c7033/espanso/src/cli/service/linux.rs#L276 (😆)
