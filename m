From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 30 Dec 2022 19:16:31 +0000
Message-ID: <202526.c1368059400@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1368059400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is done without any metrics for benefits

Do you have a suggestion how to get some meaningful metrics? We could do some benchmarks but they are meaningless for day to day usage. I don't think you can generally say this will improve things in every possible scenario but overhaul it should have a positive impact. 

> 'm going from the PR description which states _older than Westmere_.

forgot to update that

> Though this is exactly the kind of hardware I expect to see sitting as the way older system running one's on-the-cheap NAS or home server. Not everyone is upgrading every few years and left with recent hardware to run as a home server.

I also expect those systems to not have enough RAM to evaluate themselves and need to be remotely deployed.

> This is also the kind of hardware that was heavily advertised by some cloud operators, and still is! I can start renting a "fresh new" (used) dedicated server without SSE4.x support without actually searching for it. In fact it's the first result from that vendor. _Atom N2800_, cedarview, is newer than Westmere by approximately a year, and yet still doesn't support SSE4.

Which? One of the best price/performance provider in Germany, Hetzner, is giving out skylake for their virtual machines. I also checked ovh and the oldest server I could find had a CPU from 2011.

> This will happen suddenly. The change will happen suddenly. The whole world will be rebuilt. What may not be sudden is software that stops working. It will not include any sort of verification that requires the CPU to have the required instructions.

For other major breaking changes we also only wrote an entry into the changelog, unless I am forgetting one where we took special care to handle it.

We could add a check to the activation script to just fail if the cpu is to old.

> So in many ways, unless I'm wrong, this is way worse, since things will appear to work after an update, but some things will throw `SIGILL` hapazardly. A clear "this CPU cannot run this software" would be preferable here.

Then people did not read the changelog. Also after this PR it is clear what the oldest supported CPU arch is. Right now it is unclear and in reality some software already is not working on old hardware.

> Right, but shouldn't this go through an RFC beforehand?

I like to spend my time on other tasks where I directly feel the impact instead of spending on discussions. 

> to duplicate the jobsets if we can get more hands and money to have builders for that, but if we could do that, I would spend that money on getting x86_64-v3.

I personally think this would be a waste of builders and storage if we duplicate everything.

> Could we split the changes and upstream on master the bare minimum to support the final switch (without introducing unwanted changes?)?

#208398 not much, we still have 4 commits in this PR.

---

My home hackspace runs entirely on donated hardware and all the hardware we have is westmere, haswell and newer.
