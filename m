From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 27 Aug 2021 15:34:38 +0000
Message-ID: <131618.c907290242@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-907290242
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've had to bump reFind in this PR as a follow-up to the gnu-efi bump.
> 
> @andir thank you!
> 
> > What exactly did we test when we initially merged this? Nothing?
> 
> good question. i merged it, so i try to answer it
> 
> @- and i just reviewed the changes. @maxeaubrey stated in the PR that they have built it (but on closer inspection not that they tested that it actually works)
> 
> it's a PR against staging that rebuilds 5000+ packages, so we can't really test it all before merging. to my knowledge the current workflow is to just merge and see what breaks... (kind of _move fast and break things_ mentality
> 
> i didn't thought much about the impact of this package, also because of the existing positive review and wasn't aware that it could break systemd, refind or the ISO
> 
> with this knowledge i would test that particular case with nixos tests. it would help if the package has a maintainer that is aware of the packages impact, but this package has none and even when packages have a maintainer, they are often unresponsive...

I am sorry if things came across as offensive. It certainly frustrates me because I have a situation like this every half-year. Whenever I just managed to motivate myself to tackle an issue in nixpkgs. It makes me question the quality we are aiming for over and over again.

Perhaps I am just overly cautious when reviewing and opening staging PRs but I often build the small NixOS test set as smoke test of these changes (with multiple batched up). It might take a few hours on current machines but as a contributor I want my change to be taken seriously and my contributions to be of certain quality. If I continuously submit PRs that break stuff then that isn't really pleasing to me.

> @andir do you think we (as a community. does not have to involve you) should discuss this further or is this status acceptable?

I think we as a community have to discuss what a maintainer is and what has to be expected and what they can ask for.  Part of the problem is likely a few people doing a lot and getting overwhelmed when they can't keep up their work for a few days/weeks.

Another ingredient is those that actually care about a package not responding fast enough for the "moving fast and break things" mentality. Personally I don't think we can "move fast and break things" while honoring maintainers that aren't full-time on the project. Perhaps we have to slow down / be more clever about when to upgrade a package. I as a maintainer have received automated package bump PRs of minor version that were just... not really useful for us at all. That has certainly tuned my attention whenever I get a ping. I just ignore most of them unless they manage to have a good title, commit message / problem statement.


> > I hope this is all the fallout we will see but I really don't like doing this as part of this work.
> 
> that's totally fine. you suggested to add it here. maybe don't do that next time. i'm sorry for the inconveniences!

At the time I wasn't aware of the size of this and it is absolutely not your fault that the scope exploded. I accepted the bump and the associated risks. It just showed up that the initial bump had more to it than was known at the tme.
