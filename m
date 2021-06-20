From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sun, 20 Jun 2021 20:46:46 +0000
Message-ID: <113903.c864609816@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-864609816
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What does everyone think about turning oomd on by default? At least my system livelocks so badly (for dozens of minutes) without oomd that it is frankly unconscionable to be shipped to end users that way.
> 
> Note that turning this on by default is a _horrible_ idea, as of:
> 
> > How will this work if everything is in the same cgroup?
> > It will not work as systemd-oomd acts on a per-cgroup level. Applications will need to spawn processes into separate cgroups > (e.g. with systemd-run) or use a desktop environment (e.g. GNOME, KDE) that does this for them.
> 
> In practice it means that it will kill _whole user session_ if you are using a window manager.
> I have managed to [hack around xmonad](https://github.com/kanashimia/nixos/blob/e2931ba7c3e59392b73085f7b6e04197a8df8831/modules/window-managers/xmonad/xmonad.hs#L20-L26) to start every app in a separate cgroup using `systemd-run` , but requiring every user to do this is bogus.

One more reason oomd should be opt-in is that, unless I misunderstand, it seems to require swap.  But swap is less and less necessary as RAM gets cheaper.  I'm not running any swap at all these days, just enough RAM that swap isn't needed.

I like the concept though, and it would be nice to be able to run it regardless of swap config.
