From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Wed, 10 Feb 2021 16:23:23 +0000
Message-ID: <102242.c776831432@nixpkgs.nixlore.dev>
In-Reply-To: <102242@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#issuecomment-776831432
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will do a module later, I'll need some help

@luc65r I have a module ready to go: [greetd.nix](https://git.c3pb.de/jens/dotfiles/-/blob/master/modules/greetd.nix).
Would it be ok for you if I create a PR for that?


> [...] mobule possibly needs to be moved (where do wayland based DMs go?)

Technically greetd is not wayland-based and makes no assumptions about either the greeter or the session (relevant quote from the docs: "If you can run it from your shell in a TTY, greetd can start it").

That doesn't really make classification easier though. I guess `display-managers` is fine? There is a hard dependency on PAM, so `os-specific/linux` would also be correct.
