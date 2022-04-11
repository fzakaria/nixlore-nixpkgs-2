From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 20:03:59 +0000
Message-ID: <168213.c1095512360@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1095512360
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sigh. I would appreciate it if you would give an approval-review to that PR then, or at least poke the people who are in a position to merge it.

I'll try to look into it soon (if I'm lucky I have access to hardware to test it).

I can sympathize with your frustration. I don't think it's a technical problem (what isn't solved already should be possible to), really, which is why I think everyone is so hesitant. We need to decide whether to add support for this (these) new platform(s) and the discuss how to and to what extent maintain the support.

I must say that we have a really bad track record with decision making, the RFC process is slow and has a tendency to delve into trivial things, and apart from that it kind of hinges on individuals (this is a general problem, e.g. adding machines to Hydra can be done by a low one digit amount of people to my knowledge). For this we don't need an RFC, as there's enough precedent for platforms being added without one, but it also serves as diffusion of responsibility.

Also in my mind I am increasingly hyper-aware that adding support for something is always a risk, i.e. you are forced to keep it in that way afterwards and it is often difficult to gauge, how feasible that'll be in the future (especially with key people leaving, lack of CI / resources for testing / …). This is not to say that I'm not in favor, just to explain my (and maybe other's?) hesitation. With the improved bootstrapping by having the necessary tools cross compiled by Hydra first and the fact that it is Linux platforms we are talking about, it should be pretty safe overall.

If I recall correctly, the riscv64 support was also stuck in limbo for quite some time. I suppose mips and powerpc may also be a tougher sell / spark less interest for people (as opposed to the recent additions relating to aarch64/riscv64).

> One of the most dissatisfying parts of my experience with the mips64 support was everybody kind of dodging merges/reviews by making PR X a draft until PR Y merged.

At least I can assure you that I'm very prepared to merge *this* PR, as it is actually my area of responsibility.

> Western Semiconductor offered to donate about $1,000 worth of mips64 hardware to nixorg with no strings attached. @grahamc mediated discussions with the nixorg board (or whatever it is called), who initially agreed to accept the donation. I asked for a shipping address and then things sort of went to radio silence.
> 
> Anyways I am open to possibly doing something similar for power64le, but since the hardware is about 12 times as expensive (and about 100 times higher-performance) it would be a longer process to get that approved and there would be additional conditions -- like agreeing to return the hardware if it isn't being used.

That sounds pretty exciting.
