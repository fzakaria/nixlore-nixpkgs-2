From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Fri, 14 Oct 2022 23:42:14 +0000
Message-ID: <195416.c1279596002@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1279596002
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently going through all the scripts and figuring out their
dependencies (coreutils is needed but missing almost everywhere. It's
likely that it's in `$PATH` anyway, but i still consider it cleaner that
way.)

@McSinyx Why have you added the kbd package to the deps of framebuffer menu? For
openvt and chvt the script is explicitly using busybox, or is there
another occasion where it's needed that I'm missing?

Also, the more I'm thinking about it, the less I like the Idea of
including `$PATH`. It simply goes against the nature of stateless
packaging and introduces side effects (which, admittedly, can be desired
for overriding, it's really a two-sided sword and I have yet to come up
with a good solution).

I'm pretty new to nixpkgs, so I might be wrong, but another thing I'm
not 100% happy with, is the handling of the `menuChoice`. The system you
introduced is definetely a cool concept, but I see two minor flaws:
1. I don't like the fact that menuChoice is being passed in as a string,
is there a "safer" way of doing this, such as, speaking in terms of
traditional programming "defining an enum" which contains all possible
options?
2. I'm not sure about that one, but i don't like the fact that
apparently `menuChoice` is mutually exclusive. We don't provide proper
support for use cases where i.e. the user want's to use both dmenu and
bemenu. I'd like it if the user could do something like this in his
`environent.systemPackages`:
`(mepo.override { menuChoice = [ dmenu bemenu ]; })`.
Also, with the current situation, I'm not sure what would happen if
someone installs both mepo-zenity and mepo-dmenu.
On the other hand, with the incoming upstream deprecation of multiple
menu systems, I'm not sure whether it's justified to put too much effort
into this problem.
