From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Mon, 28 Nov 2022 19:07:26 +0000
Message-ID: <199851.c1329608031@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1329608031
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This looks like a simple misunderstanding of all the other infrastructure versions' relation to Quicklisp.
>
>Do you mean lisp-packages-new loads every QL system independently, discards the QL supplied dependency info, instead lists the systems actually loaded into ASDF, and dumps that as the *real* dependency info? If that's the case then I agree with you: I misunderstood. That would certainly be an interesting and valuable approach, and it would be a cool challenge to solve this for different lisps and different target systems (packages have different dependencies depending on host OS and arch).
>
>If, rather, lisp-packages-new just accepts the dependency info from QL, then... I don't understand what you mean here. Where's the misunderstanding?

Old quicklispPackages do load-then-analyse with Quicklisp to generate the dependency list. -new does trust Quicklisp more — but it still just uses it as a first iteration of dependency data, in update-time, not in buid-time.

>> Like the real thing is your approach to the question of which-asd-file via deduplication. What you declare a difference is just a lack of a useful feature that can be added on top without changing your design.
>
>I mean... yeah, when I read this sentence it almost sounds like we're disagreeing, but I completely agree with this and it was my point the whole time. Sorry for expressing myself poorly?

I mean, good if we are agreing, then it just mean you should not stress Quicklisp part more than «not yet implemented or specifically planned».

(And so we are back to my wondering if it is in a good shape for drop-in replacement of the actual build-time for lispPackages, with dependency data still mostly managed via Quicklisp dumpers we already have, with some manual overrides and some manually added packages)
