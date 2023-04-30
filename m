From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 30 Apr 2023 22:08:39 +0000
Message-ID: <160923.c1529150752@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1529150752
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, a few jumps ahead and it turned out that the version of joplin I had on my environment was bundling an unpatched `xdg-open` that ignored `NIXOS_XDG_OPEN_USE_PORTAL`. I thought it was using the system `xdg-open` but I noticed in strace that it was launching `/usr/bin/xdg-open` which after inspection pointed to: `/nix/store/hr3ks9p076js1r8v4p531nml3k0cqsvb-joplin-desktop-2.8.8-usr-target/bin/xdg-open`.

Updated joplin and now Firefox is opening as expected. Confusion mostly cleared though still surprised with the behavior.

@lilyinstarlight Thanks for the help troubleshooting this. Your last comment pointed me in the right direction.

Edit: Perhaps a warning to future readers of this thread. Even though the system's `xdg-open` may have been patched to use the portal, a bundled `xdg-open` may still lack the workaround.
