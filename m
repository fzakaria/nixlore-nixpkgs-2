From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 27 Apr 2021 09:23:37 +0000
Message-ID: <105026.c827458700@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-827458700
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently learned there's an upcoming deadline on April 30 for changes to be included in 21.05 ([21.05 Release Schedule](https://discourse.nixos.org/t/21-05-release-schedule/12528)). I hope we can get these changes in by then to have some Apple Silicon support in the stable branch. I've rebased onto current `staging` and will fix the evaluation errors with help from ofborg.

I was hoping for #111487 by @Ericson2314 to land before merging this, but I don't know if that's going to happen before the deadline. If not, the version in this branch will probably suffice (the damage is limited to llvm 11), but they should be reverted in #111487.

As for trusted bootstrap tools, I plan to remove the provisional tools before merging (null out the url and hashes). After all the structure is merged, we can easily drop in or backport bootstrap tools.

@bobrik In this rebase I ran into a small merge conflict with the gcc 10 changes ("gcc: native aarch64-darwin support"), but I don't know why they're necessary so I have omitted them. As far as I can tell, they only affect aarch64-darwin so we can merge them after the deadline without massive churn.
