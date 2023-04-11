From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `scribus --version` crashes
Date: Tue, 11 Apr 2023 15:29:24 +0000
Message-ID: <225751.c1503616745@nixpkgs.nixlore.dev>
In-Reply-To: <225751@nixpkgs.nixlore.dev>
References: <225751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225751#issuecomment-1503616745
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this error, but in an unexpected way. It seems to depend on the display manager/environment. On Sway (Wayland) the command exits fine. On a new TTY without any graphical interface, the command coredumps even sooner than in your example.

It looks like tricking Scribus might work? Running `DISPLAY=:0 scribus --version` on my TTY shell worked out fine. Could you try wether that hack works for you too?

Any fix that is more elaborate than this should probably be addressed upstream.
