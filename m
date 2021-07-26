From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Mon, 26 Jul 2021 19:47:36 +0000
Message-ID: <131322.c886978629@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886978629
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A user that wants the latest version of hugo, but stable everything else can use an overlay. On the other hand, what is a user to do if they use hugo as part of a complex pipeline and they depend on its stable behaviour? The only choice you're giving them now is to stop updating and then they don't even get any security fixes.
> 
> Ok good. I don't understand however why the only choice I give is to make them stop updating. Just for my information, could you pease elaborate?

I don't really know if this is elaborating or just restating:

Users who choose the stable branch choose it for a reason. If a user who has chosen the stable branch frequently has their workflow broken because of bumps being unnecessarily backported, the only action they can take is to stop updating and stick with an old revision. And then they won't get security updates. Or they stop using nixos, and I find myself still having to be building custom `.deb` packages in 2031 :wink: .

> > To broaden _your_ reasoning, there's no point in having a stable release at all if it just contains the same versions of everything in unstable. And, in wanting to use the stable branch as a base for your new hugo, you're rather relying on other package maintainers _not_ backporting random bumps - because then it would just be the same as using unstable. So it's a bit of a "one rule for them, another for me" situation.
> 
> That's true.
> 
> I'm a newcomer with Nixos, and I'm still having trouble seeing why it would not be possible when you see how easy it is to backport something.

I'm not sure what you mean by "not be possible", but if you're suggesting backporting everything to stable, then we already have what the results of that would be, and it's called unstable.

> > Stable backports should really be for security updates or important bugfixes.
> 
> That is also very difficult to set the limit. For me providing updates for software like Hugo, Telegram, Codium, Signal... even a minor version bump, should be backported.

Then what's the difference between stable and unstable?

> Anyway, I'm here to learn, and I think that there is a inconsistency with what you're saying and what's written here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes and this is also why I submit those backports.

There is a _huge_ inconsistency, yes. The problem is that that document is extremely ambiguous and more or less opens the door to backporting _anything_. But there are an increasing number of us who want to be able to use nixos at work without having to apologize for that crazy upstart distro we suggested breaking our deployment again.
