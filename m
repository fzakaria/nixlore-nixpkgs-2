From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Fri, 13 Aug 2021 16:14:50 +0000
Message-ID: <133542.rc688630053@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688076712@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688076712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688630053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -10,7 +10,7 @@
>  , semver
>  , setuptools
>  , wheel
> -, pinentry
> +, pinentry-gtk2

> > equally strange.

Having to add `pinentry` separately to your env or having to override it is also strange. Most packages come with their dependencies. Exceptions to this rule do exist, like graphics driver libraries or `nix` itself, which is normally taken from the system environment.

> Any time you opt for terminal pinentry you risk to get surprising results once some other graphical tool tries to call your "terminal" tool.

Yes. It only works for text user interfaces like those built on ncurses; not for commands.
Similarly, a graphical pinentry doesn't work in a purely text environment like the linux console (non-graphical installer, etc)

------

Perhaps we should have a wrapper that only adds pinentry-ncurses if it isn't already on PATH. If the desktop environments provide their own pinentry, this should provide the optimal experience.
 - a graphical pinentry is available when the session is graphical
 - the graphical pinentry will match the desktop's UX
 - pinentry is always available for terminal software
 - small closures
 - fewer rebuilds

On 21.05 I'm getting an ncurses-only pinentry for `pinentry`, so we can change this to

```suggestion
, pinentry-ncurses
```

and follow this up later, afaic. No need for scope creep.
