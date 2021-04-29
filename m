From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Thu, 29 Apr 2021 12:17:10 +0000
Message-ID: <121140.c829190057@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-829190057
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are my responses to @sternenseemann's message in https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-829141128:

> peti has agreed to keep [the hackage-updates cron script] up for a few more weeks, maybe we can migrate this to a github action in the mean time to make it more maintainable for us?

Oh, a GitHub Action is a really good idea.  Here's some documentation about scheduled actions: https://jasonet.co/posts/scheduled-actions/.  Implementing this should probably be split off to a separate issue.

> Make sure that the haskell-updates jobset is working on Hydra
> > I think it's manageable, but I'd be great if the current active haskell maintainers (@cdepillabout @maralorn, me) could be given access to the jobset plus some basic hydra privileges (restart-jobs, cancel-build could also be useful).

Yes, I definitely agree with this.

However, I brought it up before and it didn't really lead anywhere: https://discourse.nixos.org/t/how-to-get-privileges-on-hydra-to-restart-builds/9757

I imagine it might be difficult for us to continue working on the `haskell-updates` branch if none of us have the ability to do anything on Hydra.

I'm not sure who to continue to ask about this though.  Maybe @domenkozar or @zimbatm?

-------------------------------------------------------

I also wanted to post about how I feel moving forward.

Up until now, I've mostly been helping people who send PRs to the `haskell-updates` branch, but not actively involved in the stuff peti does (clean up the `haskell-updates` branch and merge it into `master`).  I would be completely happy not being involved with the work that goes into cleaning up and merging in the `haskell-updates` branch.  However, if no one else is going to do it, I would definitely take up the reigns.  I might want to switch to a twice-monthly merge schedule instead of a weekly merge schedule to reduce the workload though.

> However I think we should organize it in a way that it doesn't hinge on a single person (to avoid a situation like this in the future).

I completely agree with this.  Ideally we'd like to find some workflow that doesn't completely hinge on a single person.  But for now, it seems like it might be easiest to have a single person who is ultimately responsible to get `haskell-updates` merged into `master` (along with everything that implies).
