From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] haskellPackages.hakyll: fix build
Date: Thu, 10 Sep 2020 11:20:15 +0000
Message-ID: <97563.c690180172@nixpkgs.nixlore.dev>
In-Reply-To: <97563@nixpkgs.nixlore.dev>
References: <97563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97563#issuecomment-690180172
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I assume you're talking about me, and I do appologize that you haven't had a good experience contributing to the Haskell part of Nixpkgs.

Let me try to explain some of my thinking so you can see where we're coming from.

The Haskell part of Nixpkgs has few regular contributors (only three of us).  However, there is a relatively high volume of drive-by contributions.  These are often one-off contributions by people that don't "follow-up" on stuff they get merged in.  So if the stuff they submit becomes broken, it is up to the three regular maintainers to either fix it up or tear it out.

Without ample comments (for example above, why were certain patches applied to hakyll, and why were they only applied when building with Linux), it is pretty challenging for us to continue to maintain all the overrides in `configuration-common.nix`.  This is doubly true when none of us personally use a package, or understand the reason for the overrides.

A lot of the work of fixing up Haskell stuff falls on @peti (since he does the weekly updates), so my main goal over the past year has been to make sure new contributions are well documented, and fit the normal style for the Haskell stuff.  This lets the other maintainers (as well as new users) easily figure out the reason for the various overrides we apply here in nixpkgs.

> I think I'll still open PRs to haskellPackages, but close them immediately, so other people in need of a fix can at least find and cherry-pick the solution.

Thanks for doing this!  I think a lot of people search for old PRs before creating new ones, so this will hopefully save some people from figuring out everything from scratch.
