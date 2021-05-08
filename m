From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 10:28:05 +0000
Message-ID: <121713.c835275758@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835275758
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Thanks for responding.

> My best explanation for your much increased request time is network delay (I guess hydra is in Europe?)

You know, this is a good explanation.  This is probably the reason it takes so much longer for me, as well as the reason that I'm seeing timeouts when you guys are not.

Let me try to locally bump the timeout from 30s to 1min and see if I still get the above timeout exception.

If this works, then hopefully we won't have to change the retry policy.

> I have the feeling a good additional idea would be to cache builds locally on disk so that you can a) resume fetching later without loosing progress and b) don‘t need to refetch all builds when fetching a new evaluation.
>
> While I dread the feature creep and additional logic going into this.

I completely agree with both of these points.

> But if this is really so much network bound we should consider running a few requests concurrently.

Yeah, this might be a easy way to speed up the script.  Although like you said above, it is hard to know how much we are able to hammer Hydra until we start causing problems for other people.

> I think aborting on unfinished jobs is not the best way to go because those could be e.g. all aarch64 while x86 could already be actionable.

Ah, that is a good point.

I wasn't actually following the decision very closely about enabling the darwin and aarch64 builds, so I don't really understand what the effects would be of running this script in a state where Hydra has finished all the x86 builds, but has not yet finished all the aarch64 builds.  Would the `print-maintainers` subcommand from `hydra-report.hs` still make sense?  I guess the `mark-broken-list` would still make sense though, right (since it is only currently looking at x86)?

I meant to ask about this at some point, but as a maintainer, I'm not actually sure what my responsibility would be for things that fail to build on aarch64, but succeed on x86.  Do we have some script that automatically marks `unsupported-platforms` for things that build on x86, but fail to build on aarch64?
