From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 27 Jul 2022 15:21:23 +0000
Message-ID: <169143.c1196901054@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1196901054
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the login manager you use, this won't be started if it doesn't use [`xsessionWrapper`](https://github.com/NixOS/nixpkgs/blob/4a1f5a1a7da8bcf205f4f691408f8cc0bd906fee/nixos/modules/services/x11/display-managers/default.nix#L90) + [`xsession`](https://github.com/NixOS/nixpkgs/blob/4a1f5a1a7da8bcf205f4f691408f8cc0bd906fee/nixos/modules/services/x11/display-managers/default.nix#L450), which is why it's a problem for @nrdxp.

To workaround this with greetd, I created a `wayland-session` wrapper that handles this: https://gitlab.com/kira-bruneau/nixos-config/-/blob/main/environment/desktop.nix#L137-148.

I was planning on upstreaming my changes, but I wasn't quite sure how to generalize it (and what to share with xsession). I also really wanted to look into refactoring the messiness between `xsession` & `xsessionWrapper` (I think it should just be one wrapper script).
