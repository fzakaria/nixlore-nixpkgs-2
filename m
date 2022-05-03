From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: XWayland Broken
Date: Tue, 03 May 2022 05:31:21 +0000
Message-ID: <171320.c1115753026@nixpkgs.nixlore.dev>
In-Reply-To: <171320@nixpkgs.nixlore.dev>
References: <171320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171320#issuecomment-1115753026
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem, it doesn't happen all all the time, but it's frequent.

Next time it happens, can you run `systemctl --user status plasma-ksmserver.service` and see if it's failed?

Because of ksmserver's dependency on X11, if XWayland dies, _everything_ dies. The Wayland session still works, but am unable to log out, shutdown, etc.
Anything that tries to access the X11 socket blocks indefinitely (including vim, I've had to force `guiSupport=false` just to keep using it).
