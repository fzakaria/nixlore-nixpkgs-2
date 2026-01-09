From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 20:31:45 +0000
Message-ID: <160923.c3730479258@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3730479258
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > as evidenced by the fact that they don't inherit `PATH` in the first place
> 
> That's a wrong premise

No, it's correct. They even deprecated bringing in all envvars forcing you to selectively choose which envvars to bring over. Things like `DISPLAY` have pretty limited impact, but `PATH` is massive.

> You seem to place a lot of meaning to the fact that it's run as a systemd service. But 1) it doesn't need to be

I never implied the portal had to be a service.
 I'm concerned about the suggestion to pollute the entire systemd user session over one service, which itself is an impl detail. 

It's not a "red herring" because you're proposing to use that impl detail as a reasoning to blast the user session.


> systemd is a way to run code in a controlled environment, yes, puncturing it exactly where you need to.

Yes. The suggestion to import PATH across the entire systemd user session is akin to opening floodgates.





> > That's a terrible idea, a user's PATH is full of all sorts of binaries that should not be part of a systemd service without explicit opt-in.
> 
> It bears emphasis that exporting PATH does not make anything "part of a systemd service".

‌‌Your response has nothing to do with what I wrote. Reread please.




> Presence or absence of PATH is not, in any case, anything remotely resembling a security boundary.

It's a "surprising behaviour" boundary that can incidentally have some security implicaitons, but that's not the main point. ‌The point is that systemd is not the same upstream as flatpak, and whatever the flatpak people suggest doesn't mean it's not a massive violation of user expectations.





> * It's much harder to determine what PATH the user expects from scratch in a clean environment than it is to propagate the path that the session was started in.

Much easier than debugging problems like why _unrelated_ user services work on one machine but not another. Mixing declarative and imperative config is bound to cause hard to debug issues.
