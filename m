From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 05:03:30 +0000
Message-ID: <160923.c3727205867@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3727205867
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a terrible idea, a user's PATH is full of all sorts of binaries that should not be part of a systemd service without explicit opt-in.

Might be, but *the portal* absolutely needs to have binaries in path in order to execute .desktop files (like Firefox) correctly. And the paths in the .desktop files should not be absolute (see the discussion in https://github.com/NixOS/nixpkgs/issues/308324).

The need to propagate PATH to xdg-desktop-portal for it to function correctly is also explicitly documented by xdg-desktop-portal (https://flatpak.github.io/xdg-desktop-portal/docs/system-integration.html).

The only reason why Chrome currently works while Firefox doesn't is that Chrome doesn't follow the best practices and has an absolute path in its .desktop file.

Personally, I do not see why the "systemd service" nature of this makes it a particularly bad idea if we accept the idea that the *portal itself* needs to have the PATH.

But, I am curious to hear your thoughts on how this could work any other way.
