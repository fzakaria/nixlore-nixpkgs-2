From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Thu, 05 Nov 2020 22:57:14 +0000
Message-ID: <102662.c722693019@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-722693019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @roberth we could create a staging-release project, and just have the PR's queued to merge.
>
> But I wouldn't be opposed to having a `staging-20.09` and a `staging-next-20.09`.

Staging/staging-next was the first thing that came to mind, because we're using that for unstable.
A project might work and seems easy to implement but perhaps also less consistent. Reusing an existing process and potentially tooling for it at some point seems quite attractive. I think you're in a much better position to decide though.

> Taking a step back and looking at the process though. Was there a way to prevent some of these backports before branch-off? Obviously security patches will trickle in, but a lot of these items look like they weren't stabilized (enough) during ZHF.

In hindsight, I'd consider the lack of a ghc on aarch64-linux a blocker, but I was unaware because admittedly I wasn't as active during ZHF. I use the releases normally; using unstable would be a way to discover this particular problem earlier, but I don't feel like the qa on unstable is sufficient. I've been thinking about the fact that with the current pace we seem to be releasing 1/3 of the time. I don't think that's a particularly meaningful metric, but still intriguing. What if master was a proper rolling release? ZHF would be instant and the only extra work goes into user testing and backporting after release.

Another factor contributing to the churn is that I couldn't know in advance that a package that built correctly on my hardware was going to fail because of an arbitrary restriction in hydra, the output size limit. `nix-build` can't tell you that.

The churn around `tzdata` was part bad luck, maybe part bad process. This time around, the format changed, which seems like an exceedingly rare event for a "boring" package like that. It's a package with high expectations of quality, to the point that Time-Effective Volunteerstm will assume that a test suite is at fault, rather than the timezone data format. That's the bad luck part.
Process-wise it could have been prevented by requiring a formal risk assessment for each update PR ;). Realistically, better testing automation would make it less labor-intensive and more reliable. A bot could bisect a set of changes and produce a list of failed logs per PR. The automation is nice, but what's better is that the errors are isolated and accumulated, which makes a big difference in this case. It's hard to judge a problem like this from a single test case, as people do when they encounter the single package that breaks for them. Having them together in a list makes it easier to see that it isn't an isolated problem and having all the logs helps with diagnosing the problem. I only realized the problem at the third log.

Ultimately we should try to catch mistakes earlier, but until we have automation to enforce that, I think we can emulate it by holding off changes to keep staging iterations short. If we don't enforce a green master, reverting seems like the most reliable way to keep it green.

Did I zoom out too much process-wise? :thinking: I do think it ties back to testing more and rejecting/reverting more.
