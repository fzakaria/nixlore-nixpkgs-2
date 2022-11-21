From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Mon, 21 Nov 2022 21:24:07 +0000
Message-ID: <201798.rc1028527680@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231600@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1028527680
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      ln -s ${decorator} decorator-5.0.9-py3-none-any.whl
> +      ln -s ${pickleshare} pickleshare-0.7.5-py2.py3-none-any.whl
> +      ln -s ${Pygments} Pygments-2.9.0-py3-none-any.whl
> +      ln -s ${traitlets} traitlets-4.3.3-py2.py3-none-any.whl
> +      ln -s ${six} six-1.16.0-py2.py3-none-any.whl
> +      ln -s ${ipython_genutils} ipython_genutils-0.2.0-py2.py3-none-any.whl
> +      ln -s ${ipdb} ipdb-0.13.9.tar.gz
> +      ln -s ${Cython} Cython-0.29.26.tar.gz )

This is also a bit worrying to me. Part of the problem is that we're going to need *continuous* integration and testing with upstream's builds in order to make sure this works, and keeps working. It's one of those cases where if you update regularly you can catch small things, but imagine updating this 6 months down the line; it could very well evolve into a nightmare. But either case isn't ideal: it basically means we have to continuously track development, and that's a serious burden, especially when Sapling probably has, I'd assume, half a dozen engineers working on it actively (so somewhere between ~6-times and ~infinity-times more horsepower/manpower when compared to our package, in practice. I'm happy to help co-maintain this expression but I do have limits on how much pain I can tolerate.)

This leads into another issue: quality control. It is *very* possible we have gotten things wrong here that won't crop up until further down the line. There's a very real and big problem that can happen when downstream distros try to deviate too much from what upstream intends to happen. You literally want your version control system to be the *last* thing that does this, because it's very possible to end up in dangerous or extreme situations where e.g. you will desperately need a fix before you can continue your work at all.

I'm not saying that we should shelve this PR, or that it doesn't work as it is. But I think caution and communication with upstream is needed here.

---

@pbar1 Concurrently while we keep working on this, do you think it would be possible to use your intra-Meta connections to ask one of the developers to pop by here? I get the impression you aren't on the Sapling team, and having someone who has an idea of where the project is headed at the moment would be great.

I ask since I remember reading the HN thread and one of the developers stopped by saying things like they are continuing to target more parts of Sapling in Rust than Python for various reasons. This kind of stuff is what I want to know, it's *extremely* relevant to us if Python will keep shedding its skin and get replaced. That would mean some complexity now is more tolerable (because over time we'll get to remove it.)

There are other things. I strongly suspect Nixpkgs is the first system trying to package Sapling externally, due to its complex dependency chain and Nix's ability to handle that.[1] I also suspect Sapling was overwhelmingly designed for Meta's context (not really a suspicion, to be fair) and in practice *many* software developers aren't aware of the constraints package maintainers are under &mdash; (no shade to the Sapling developers, it's something most don't need to be aware of.) I think it would be very good for us to communicate with them if only to set some expectations of what we think would be good, versus what the plans of the Sapling team are.

If we could get some basic communication going about expectations on both sides &mdash; I think that would be really valuable here for both sides.

In the mean time I'll try to address any minor nits I see and test this expression, but I would love to actually get any input from the Sapling team here, see what our priorities are, etc.

> [1] Worth mentioning most systems would give up on the hopeless complexity here but Nix can actually handle it, so we should count our blessings but remember, nothing is free.
