From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Tue, 26 Jul 2022 05:21:21 +0000
Message-ID: <182824.c1195016225@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1195016225
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Like having a service that gets started with a custom smartctl wrapper first in $PATH that runs sudo $real_smartctl and have the nixos module configure sudoers accordingly?
>
> I like this approach, what about creating something like a per systemd service `secutiry.wrapper` option, just like `systemd.services.<name>.path` but with an extra step of wrapping, together with countermeasures to avoid other processes calling the wrapper directly. (This sounds more and more like a few lines in the sudoers file as I'm typing, oops)

Sounds nice, but I'm not sure I'll have the time/energy to work on that.

It sounds like something one could write an RFC for: `Prefer sudo wrappers over setuid in NixOS modules`? (And the only remaining users of setuid wrappers would be humans?)

> [...] with countermeasures to avoid other processes calling the wrapper directly.

The only thing that comes to mind is group membership. (E.g. think of DynamicUser= services.)
