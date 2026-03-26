From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 26 Mar 2026 05:49:48 +0000
Message-ID: <188086.c4131882170@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4131882170
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the primary concern is maintenance burden, I would be happy to submit a PR [...]
> 
> That is the preferred outcome. You will need, though, to explain in your PR in a convincing (hopefully brief, easy to consume) manner:
> 
>     * How your solution does not (is not expected to) break any existing users (e.g. non-NixOS/FHS users as, from a glance, is the concern with `/usr -> /etc`).
> 
>     * How your maintenance plan, including promptly addressing potential fallouts later during updates and release cycles, is realistic (e.g. "this shouldn't cause any fallouts because [...]", or "I'm well positioned to react/rebase the patch because [...]", or "we won't have to rebase the patch because I'm confident about getting it upstreamed").
> 
>     * What the UX for the use-cases discusses in the preceding conversation is like.
> 
> 
> These three items basically amount to saying "I've familiarized myself with all the prior work&discourse and I'm confident I'm competent to make this decision". That's more or less what a maintainer does, in general. We often skip most of these questions when we recognize frequent contributors. The reason this PR has stalled is that, apparently, none of the maintainers, esp. none of the maintainers with commit access, needed this feature bad enough personally to carry out this work.
> 
> I'll be honest, I still haven't re-read this thread since more than a year ago. It seems like you have. So yes, maybe you are the person to make this happen?

Yeah, the main downside of the `substituteInPlace` approach is that it leads to unexpected behavior on non-NixOS systems. However, I would argue that this is still better than the status quo---currently Chrome on NixOS is missing a feature that it has on all other operating systems. In the alternative, the feature would be available to everyone with the drawback being that people outside of NixOS who use the feature would be inconvenienced (they would have to find documentation on the NixOS-specific behavior).

It's definitely preferable for a feature to be inconvenient to use over being impossible to use, and furthermore probably more people using nixpkgs' Chromium are on NixOS than non-NixOS (I don't have data so I may be wrong here). More fundamentally, I think that NixOS should be a first-class citizen in terms of nixpkgs package support.

It's definitely a compromise, but it would be great to hear from the maintainers about whether the `substituteInPlace` approach could help alleviate their maintenance concerns.
