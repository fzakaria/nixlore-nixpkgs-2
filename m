From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 22 Dec 2025 19:24:49 +0000
Message-ID: <205690.c3683822630@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3683822630
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update of sorts: with the PRs linked above and some other stuff that is not in a state to be shared yet my system rebuild is slowly getting closer to completion, but there are some biggish issues to solve still:

* `passAsFile` breaks `__structuredAttrs` and I'm not sure if there is a nice way to make things compatible with both.
* My biggest blockers at the moment are various broken wrappers caused by the [evil `substituteAll` function](https://github.com/NixOS/nixpkgs/issues/237216). I think there is some merit to addressing all of those first (even if they don't block my particular build), especially since a bunch of them are rather deep inside the package hierarchy and as such making attempts at fixing them are rather costly for me in terms of rebuilds/testing.
 
I've tried to make as many fixes as possible without setting `__structuredAttrs = true;` explicitly, but sometimes it's hard to avoid if no neat solution exists for both cases. In terms of rebuilds/testing I would prefer to start enforcing `structuredAttrs` on anything close to root packages so that they only have to be tested once and will stay compatible with `structuredAttrs` and leave the leaves free to dangle with no explicit mode set for now for less churn. But that's just one opinion :)

I expect I'll be taking a bit of a break soon - I hope that some of my PRs will be merged at some point and trickle down to master so I can make a new clean attempt with a bunch of fixes already in place. If anyone wants to take a look at my current branch I use for testing: https://github.com/SFrijters/nixpkgs/tree/structuredattrs-prs-stacked - it consists of clean commits that have been cherry-picked for PR as well as various attempts at fixes and other hot garbage, so beware.
