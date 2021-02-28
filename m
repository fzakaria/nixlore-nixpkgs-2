From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Sun, 28 Feb 2021 02:39:32 +0000
Message-ID: <113657.c787222773@nixpkgs.nixlore.dev>
In-Reply-To: <113657@nixpkgs.nixlore.dev>
References: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657#issuecomment-787222773
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether we should depend on openssh

I think that's probably fine; it already requires Java (large), Mesa (large) and openssl, from which openssh is not a large step.

So I'm adding it.

> You might also think about adding `twm` on the same line (because this is the default window manager).

Done.

Note that on e.g. nix-on-Ubuntu, the [`~/.vnc/xstartup.turbovnc`](https://github.com/TurboVNC/turbovnc/blob/ffdb57d9/unix/vncserver.in) startup script that [`vncserver` writes](https://github.com/TurboVNC/turbovnc/blob/f39660050547e7e5730a34c358691b6b5ac245a8/unix/vncserver.in#L642) checks for `/usr/bin/gnome-session` and `/etc/X11/xinit/xinitrc` before falling back to `twm`, so I had to move those out of the way to test that it works by default.
