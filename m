From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 23 Dec 2022 08:04:08 +0000
Message-ID: <202526.c1363713833@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1363713833
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Was this assertion verified? How much are we talking?
> 
> Generally you can say depends. Some software benefits majorly from being compiled with newer instructions while others sees no change.

So this is done without any metrics for benefits, got it. I don't mind the change if there is a good rationale and actual day-to-day gains, but otherwise it sounds like cargo-culting and/or superstition.

> > Furthermore, do we have an idea of how popular or how unpopular the CPU generations left behind are with our users?
> 
> No, we have nothing like debian popcon.
> 
> > How likely are we to suddenly make NixOS unusable on someone's deployment?
> 
> Should be pretty unlikely. We are talking about CPUs from the core 2 duo era, before the i branding was a thing. The better Xeon CPUs have a whopping 4 threads and max 16 GB of RAM across all slots.

This includes the very start of the `i` branding, unless for some reason Nehalem, which is older than Westmere, doesn't count... it is unclear. I'm going from the PR description which states *older than Westmere*.

Though this is exactly the kind of hardware I expect to see sitting as the way older system running one's on-the-cheap NAS or home server. Not everyone is upgrading every few years and left with recent hardware to run as a home server.

This is also the kind of hardware that was heavily advertised by some cloud operators, and still is! I can start renting a "fresh new" (used) dedicated server without SSE4.x support without actually searching for it. In fact it's the first result from that vendor. *Atom N2800*, cedarview, is newer than Westmere by approximately a year, and yet still doesn't support SSE4.

> Also this won't happen suddenly. unstable is unstable and breakages can and happened in the past and for a stable update people are expected to read the changelog and this change is the first entry.

This will happen suddenly. The change will happen suddenly. The whole world will be rebuilt. What may not be sudden is software that stops working. It will not include any sort of verification that requires the CPU to have the required instructions.

So in many ways, unless I'm wrong, this is way worse, since things will appear to work after an update, but some things will throw `SIGILL` hapazardly. A clear "this CPU cannot run this software" would be preferable here.

And "unstable is unstable" is a bad take. Its name is a shame, but it should be named *rolling*, which is rolling-up changes to the next release. For all intents and purpose, it is a rolling release, and should be treated as always green. Breakage is not fine.

Another way to see this, while you say "this won't happen suddenly", this will happen for the next release, so within six months someone with such hardware will have no way forward, even on stable. Suddenly at release time they are left with about a month of updates to figure out a solution.

> > Do we have a migration path to prevent activating a generation that can't be used on a incompatible hardware? It would be awkward if a remote system that may not have proper remote console access is updated and now suddenly can't run the software.
> 
> No, like for any other software update or change we do. This is already a gamble with every update and eventually it will fail. Right now nothing prevents programs from enabling sse3/4 or avx in their build scripts and some already do that.

And yes, this is already an issue. We've had software fail to build hapazardly with `SIGILL` since it built on older hardware than dependencies did on our diverse builders previously.

So since we already have a problem with unbounded impurities from the ambiant environment, it's fine to now break it in another way? This is a weird leap of logic, unless I'm missing what you meant here.

> > Shouldn't this go through an RFC beforehand?
> 
> I am not volunteering for that.

Right, but shouldn't this go through an RFC beforehand?
