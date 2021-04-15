From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 89.0.4389.114 -> 89.0.4389.128
Date: Thu, 15 Apr 2021 18:11:00 +0000
Message-ID: <119401.c820630361@nixpkgs.nixlore.dev>
In-Reply-To: <119401@nixpkgs.nixlore.dev>
References: <119401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119401#issuecomment-820630361
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs has issues with delivering security updates in a timely manner.

Yes, agreed, unfortunately this is pretty difficult to change though.

> Consider the approach of merging minor Chromium updates without testing

I thought about that too. I'd be happy to give this a shot but we'd have to ask other Nixpkgs committers first. IIRC no minor Chromium updates did introduce build failures so far so it shouldn't be a big problem but it also doesn't solve the problem with delayed channels (which is by far the main issue - `nixos-unstable` is quite commonly delayed by ~2 weeks IIRC).

> Alternatively, configure a Hydra jobset just for Chromium so that when the pull request is made it will be built by Hydra and can be tested sooner and hopefully be merged without needing to be rebuilt.

That's also something I thought about. It could certainly be nice for testing but it likely wouldn't make merging PRs faster (and the ability to use cached results / binary substitution more quickly would only help a few users).

> Also, can we assign additional people with merge permission to watch pull requests for Chromium updates?

Seems a bit overkill. If we'd want to really optimize that a GitHub Action would seem more appropriate (I wonder if I could actually implement that in my fork without bloating Nixpkgs with it - I might look into that if I have some spare time).

**Edit:** Oops, forgot to summarize: I appreciate your comment and I too find it unfortunate that security updates via `nixos-unstable` are slow but I think the merging of Chromium updates is currently sufficiently fast (I'd say for `nixos-unstable` most are merged within 24h and the rest of them withing 2 days - and most of the time the delay comes from the CI/CD pipeline that uploads the Chromium source-code tarballs, which usually takes multiple hours and sometimes even days). Another thing to consider is that other platforms also have delays ("This will roll out over the coming days/weeks.") and e.g. Manjaro delays Chromium updates by a week or so, IIRC.
(Oh and of course huge thanks to @danielfullmer thanks to whom we can currently merge updates so fast.)
**Edit2:** Quite unfortunate btw that the Hydra build job ran out of disk space... :o :D - https://hydra.nixos.org/build/141533082 (strange, the log seems to have changed... #wtf)
