From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Tue, 29 Nov 2022 04:23:24 +0000
Message-ID: <199851.c1330059237@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1330059237
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Old quicklispPackages do load-then-analyse with Quicklisp to generate the dependency list. -new does trust Quicklisp more — but it still just uses it as a first iteration of dependency data, in update-time, not in buid-time.

Certainly interesting, I confess I know less about the original lispPackages than the -new one. I don't know exactly what you mean about the "first iteration" part, from what I gathered it was fully using QL to populate the sqlite, and extracting that info the generate the .nix files, but I trust you when you say there's more stuff going on.

> I mean, good if we are agreing, then it just mean you should not stress Quicklisp part more than «not yet implemented or specifically planned»

Just for my reference: did you read the linked README? I don't mean to give you homework, it's just useful context for me to know what to mention, and what to leave out.

> (And so we are back to my wondering if it is in a good shape for drop-in replacement of the actual build-time for lispPackages, with dependency data still mostly managed via Quicklisp dumpers we already have, with some manual overrides and some manually added packages)

I hope I never gave the impression that this was intended as a drop in replacement for any of the two current implementations! :) In its current state this is a POC, an experiment. Even in its most theoretical best case best effort extreme, this is an exercise in different trade-offs. It's all about trade-offs. This would be a parallel or separate thing, that people are free to play with and choose over QL if they prefer.

This is a draft PR on purpose. In fact, one of my TODOs is "figure out if this belongs in nixpkgs at all", and that's not even considering "if so, figure out if other people agree" which is just as important if not more.

I would like to take this opportunity to invite you to have a real substantive look at the code and the examples. We can keep going back and forth about the way I've proposed it, but we'll keep arguing between your impression of what it is, and my inability to articulate it, neither of which might be very helpful. If you have the time: dive in, see what you think. What do you think of the deduplication mechanism? If you would use QL to update the fixtures: how would you do it? What do you think of the makeScope? Etc.

We're getting very focused on "how I talk about it" rather than "what it actually is". If you have the time, have a look, let me know what you find. 😀
