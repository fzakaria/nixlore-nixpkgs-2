From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Thu, 04 Sep 2025 09:14:10 +0000
Message-ID: <206467.c3252674132@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-3252674132
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, under "ensure" I consider (mostly bash) code that converges the current _state_ of a program into its desired state. Usually, this involves executing some kind of command against a service, e.g. running `create database` on postgres.

If I read this right, in your case upstream is handling users "declaratively", i.e. you describe the desired state and upstream takes care of the rest. I.e. the convergence is backed into upstream. In that case, the ensure* terminology is IMHO wrong: what you're doing is essentially generating config for a service and let the service do the rest. ensure* usually implies that we're doing something non-declarative, such as the convergent code by ourselves.

> I thought about this issue some more and wonder, would it be enough if we could somehow make "upstream" support 2 namespaces: one for declarative setup and one for imperative setup? With some validation to make sure the 2 namespaces are disjoint. This should lead to no surprising issue, as far as I can see.

Prior art for this would be e.g. wpa_supplicant, I wrote a patch for this a few years back which essentially allows you to have both imperatively added SSIDs and stuff from your NixOS config at the same time. In the meantime, it was even accepted by the upstream project.

If this is something, you can work out with upstream, that's a reasonable way forward.

> Sorry I don't have all the context but, assuming we can take a fresh start and we live in a universe with spherical cows, what behavior would you want from this kind of options?

The problem with ensure (assuming the rough definition I used in the upper paragraphs) is that it's non declarative (i.e. removal of the setting from your config doesn't cause removal on the target system in most cases; sometimes even updates of these settings are broken) and thus breaks promises of nixos (e.g. rolling back to a previous system generation doesn't roll back the effects of ensure* options). On top of that, the implementations are often fragile bash code.

I wrote a [bachelor's thesis](https://git.mbosch.me/bachelorarbeit/thesis/src/branch/master/thesis.pdf) about ideas how to perform these actions differently, if you speak German - chap 4 and esp. chap 5 and the prior art sections from chap 2 may be interesting. If not, I'll try to get some polishing of the codebase done and bring it up for discussion in e.g. the discourse (just a little busy with other obligations including changing jobs, so this will take a little while).
