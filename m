From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Sun, 26 Mar 2023 22:56:46 +0000
Message-ID: <223042.c1484250823@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#issuecomment-1484250823
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to review this!

> I wonder, a bit, whether there is any structure of how things are ordered in this file. e.g. you define the OS type after functions which use it.

Yeah, I definitely agree.  A few things I just threw in random places :-|

While working on this, I kept feeling like the script is starting to get complicated enough that it would be nice to expand this to a full Haskell library, so we could have multiple modules, tests, etc.  But it might be a little annoying to do that.

> Next step would be to decide whether and how we change the maintained and mergeable job. Having them as failed in the report without any failed jobs listed next to them is unsatisfying.

I was thinking about this the whole time as well!  I definitely agree.

I figure that after merging in this PR, at some point I'll get annoying enough with the maintained and mergeable job that I'll send a PR for that as well.  Maybe not on this round though :-)

Another thing I wanted to do is to stop @-pinging people for the failed Darwin jobs.  I imagine it is quite annoying to get a ping for something that is hidden by default (and likely just a flakey build anyway).

> If there are darwin channel blockers in the haskellPackages set, then they (and imo only they) should be included in the mergeable set.

I agree here as well.

Although, like I said above, a lot of times I have trouble even telling whether something is a flakey build on OSX, or something indicative of a real problem.  If we don't have people who are knowledgeable about OSX watching `haskell-updates` and proactively sending PRs, it is often hard for us to really do anything about it.
