From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 27 Jul 2022 15:54:09 +0000
Message-ID: <169143.c1196942179@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1196942179
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it looks like `GDM_X_SESSION_WRAPPER` is only ever used when running X, but it seems like it still calls xsession indirectly through the `/share/xsessions/<session-name>.desktop` files.

> For now, it'd be nice to know that, in the case where it does get started, does it also get stopped properly when exiting the session or does it only get started once when the display manager starts?

It should get stopped if your display manager is starting sessions using the `/share/xsession` desktop files (in my case greetd doesn't)
