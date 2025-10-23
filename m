From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Thu, 23 Oct 2025 09:31:54 +0000
Message-ID: <160923.c3435955539@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3435955539
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one part of the puzzle is that some browsers (like google-chrome) have absolute paths in their `Exec=` lines while others don't. Particularly, Chrome uses an absolute path while Firefox does not. This, I believe, means that Chrome will work even when `PATH` is not correctly set for the portal. Apparently the paths should **not** be absolute (see https://github.com/NixOS/nixpkgs/issues/308324).

Furthermore, I think sway doesn't update `PATH` (not filing an issue because it might may do it elsewhere; I'm actually using home-manager config myself, which _does_ seem to have the same issue). I do not know if this is an oversight or if there is some disagreement about whether `PATH` should be updated.

https://github.com/NixOS/nixpkgs/blob/4ba651b7442cba2ef940b6a1d4386a8396d20c9a/nixos/modules/programs/wayland/sway.nix#L162

As a practical result, clicking links in gnome-terminal on my sway session opens them in Chrome while almost everything else opens them in Firefox (no flatpak or FHS involved).
