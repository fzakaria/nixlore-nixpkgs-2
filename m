From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Thu, 23 Feb 2023 09:56:31 +0000
Message-ID: <217568.c1441475371@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1441475371
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think we have any signal today that we will lose by enabling install parallelism.
> 
> The signal is time and parallelism.

Sounds a bit abstract. What query should I write against local logs or hydra to catch `openssl` and other packages like that?

If I were to build interesting the problematic cases in `nixpkgs` I would consider adding something queryable.

An example of a more actionable signal:
- CPU and wall-time seconds in build phase
- CPU and wall-time seconds in install time

That at least allows you to construct a query to find suspicious cases, like: "a lot (>10s) of time in install", "install time is a lot longer than build time" and similar.

I don't think making an install phase parallel by default masks something like that infeasible. And I don't think we have an equivalent of that today as a signal.

> When refactoring ffmpeg, I mistakenly stopped building the general all target and only noticed because it was taking forever building ffmpeg on only one core despite `enableParallelBuilding`.
> 
> I wasn't building _anything_ in the buildPhase there. I wouldn't have noticed that if the installPhase _built_ the package in parallel.

How did you detect that? Did you look at the timing reported in logs? Or happened to notice it interactively?

I agree this specific use case will look differently. I disagree it overweights the benefit of faster installs for everyone.

I would say that it's a feature to get faster install in this case: if the end result is the same then it's a cosmetic issue. If the result is different - you can find about it faster as the full build is still fast.

> > I don't see a big difference in those.
> 
> Not a big difference in what? Time?

Not a big difference in the type of the problem: both do something substantial in `install` phase that is worth running in parallel.

> I'm mostly concerned about weighing this PR's merit in the time improvements in regular builds rather than broken ones as the broken ones should be fixed rather than worked around.

I disagree that `openssl` build is broken: it's not ideal but it's not incorrect.
