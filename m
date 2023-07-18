From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Tue, 18 Jul 2023 04:05:58 +0000
Message-ID: <244056.c1639353576@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1639353576
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of the initial proposal in the OP.

---
Some notes:

> The distinction between users and contributors is faint and it should stay that way. We want contributions to be easy enough for any sufficiently motivated user to become a contributor.

Yes. I included a section on preparing a new package for contribution to `nixpkgs` in https://github.com/NixOS/nix.dev/pull/650 for this reason. Generally I believe we should always try to open that pathway with our documentation.

> There is an unwritten convention to use the latest build of the manual for that purpose, and we could just make it explicit.

We should document and version-control these conventions whenever possible.

> Interspersing user and contributor documentation is highly confusing.

Agreed. General users aren't reading the manual with the intent to contribute to Nixpkgs, they're trying to solve a problem they've encountered or understand something they've read. Similarly, contributors aren't checking the manual for general usage guides, they're looking for longer-form API documentation than what they could get from comments in the codebase. To use the Diataxis model, the manual should not be both how-to guide and reference. Much of the recent energy around documentation is fundamentally about resolving this tension, in part by moving things out of the manual and into nix.dev.

> We should not expect all users or contributors to navigate GitHub or even find the plain source files.

This is true for non-contributing users. With contributors though, for better or worse (and I have a lot of opinions here) GitHub is a large part of where work gets done, and contributors need to have enough facility with it to navigate, read, and communicate, so they can gain the necessary context (from discussion like this on Issues and PRs) for their contributions to be relevant.

Strictly speaking, non-GitHub git-users can also make contributions to `nixpkgs`, but outside of adding/updating a package or module they will probably not understand how any part of the project is developing over time.

> The web, despite all its flaws, is still the most accessible digital technology we have in practice.

Agreed. We should lean into more accessibility as a general rule, but it feels inevitable to have a web component to this work anyway, for technical reasons as much as sociopolitical.

> If we want to allow users without GitHub or git knowledge to contribute, we should have a brief section showing how to navigate GitHub and git, or better yet, link to tutorials explaining that.

I'm in favor of this; after working on documentation around workflows lately, I'm thinking more and more that the project needs this. Git is a pretty fundamental part of the way Nixpkgs works in practice, and this dependency is even made concrete with Flakes.

Certainly there is a certain amount of technical maturity necessary to use tools in the Nix family, with even more required to participate in their production. All of that is *teachable*, however, and it's my belief that we have a *duty* to try and teach it, and not just on the docs team.


> We'd be missing out on a lot of mindshare if we hide away the crucial onboarding bits from our largest audience.

Agreed. It should be possible for people who aren't software developers by trade to use and contribute if they'd like to, or else we alienate [everyone else](https://discourse.nixos.org/uploads/default/original/2X/4/42212919d666e01a3a8a014d4eb7db869f287b51.png), from professional devops engineers to homelab sysadmins to data analysts to folks who just like Linux and want a nice desktop distro.

I don't see this year's survey results yet, but on these matters [last year's report](https://discourse.nixos.org/t/2022-nix-survey-results/18983) was unambiguous.
