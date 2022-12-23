From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 23 Dec 2022 07:21:10 +0000
Message-ID: <202526.c1363688199@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1363688199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm being stupid, but these numbers sound like slow-down, not speed-up.

The numbers are not representative. They are over one build each and there might be other factors involved that influenced them.

> Was this assertion verified? How much are we talking?

Generally you can say depends. Some software benefits majorly from being compiled with newer instructions while others sees no change.

> Furthermore, do we have an idea of how popular or how unpopular the CPU generations left behind are with our users?

No, we have nothing like debian popcon.

> How likely are we to suddenly make NixOS unusable on someone's deployment?

Should be pretty unlikely. We are talking about CPUs from the core 2 duo era, before the i branding was a thing. The better Xeon CPUs have a whopping 4 threads and max 16 GB of RAM across all slots.

Also this won't happen suddenly. unstable is unstable and breakages can and happened in the past and for a stable update people are expected to read the changelog and this change is the first entry.

> Do we have a migration path to prevent activating a generation that can't be used on a incompatible hardware? It would be awkward if a remote system that may not have proper remote console access is updated and now suddenly can't run the software.

No, like for any other software update or change we do. This is already a gamble with every update and eventually it will fail. Right now nothing prevents programs from enabling sse3/4 or avx in their build scripts and some already do that.

> Shouldn't this go through an RFC beforehand?

I am not volunteering for that.
