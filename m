From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 22:24:32 +0000
Message-ID: <160972.c1047268404@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1047268404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!  I have applied your three recommended changes and pushed a collapsed single-commit PR.
 
> First commit: I'd use `sway: Add systemdSupport and dbusSupport` or `sway: Make systemd and D-Bus optional` ("honor" seems inappropriate to me as those parameters didn't exist before). 

Actually they did!  They are top-level parameters that you can set in `~/.config/nixpkgs/config.nix` -- this is where I set them.  That's why it's important to use the same name `dbusSupport` across packages, rather than some packages calling it `enableDbus` or `useDbus` or something else.  These are analogous to gentoo's USE-flags.

I've changed the title to "respect" in case that carries less connotation?  Another possibility would be "don't ignore".  But it _is_ a globally-configurable option that long predated this PR, and I think the commit message should convey that.

> A few sentences in the body for the motivation/use-case would also be very nice and useful.

I have very deliberately not done that, because for some reason people get very emotional about systemd.

> I assume you're using (Free)BSD or another systemd-less OS?

I don't think my personal computing setup belongs in the commit message, but since you asked:

I've been running systemd-less, dbus-less Linux since the 1990s, and have used `runit` for process supervision since before systemd existed (I'm currently migrating from `runit` to `s6`, which is quite similar to `runit` but has many improvements).  It is sort of incredible how many people think that this is somehow impossible or defies the laws of physics.  When people express disbelief, I have to carefully distinguish between those people who are genuinely curious about how this works and other people who get very angry and upset at me for daring to use Linux without systemd and dbus.

I have a feeling some of the latter kind will probably come out of the woodwork to heckle me now that I've confessed this.

Currently I use this setup on my laptop, two workstations, eight or nine headless routers, and two headless build-farm machines.  I like it a lot; especially having an identical configuration on both my laptop/workstations vs my servers.  Other people like systemd and dbus a lot.  I think we should each get to make our own choices, and I am really impressed with how nix makes the maintenance burden of this flexibility so tiny (plus, most of it is shared with Darwin).  I don't mind having to rebuild all of nixpkgs (I would anyways, since I overlay the non-impure equivalent of `-mtune=native`).

My motivation for upstreaming these patches is (a) others might find them useful (they're mostly one/two-liners) and (b) I'm trying to whittle down the set of local patches I carry on top of nixpkgs; it's up to about 70 commits at this point and is starting to interfere with my ability to apply security fixes and upgrades rapidly.
