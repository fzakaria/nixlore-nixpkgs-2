From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 02:29:08 +0000
Message-ID: <252057.c1797281416@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1797281416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't fully understand what you're saying, but assuming you want CI to be deterministic based on the HEAD commit (that is, for the same HEAD commit you always get the same CI result),

Yep, you understood exactly what I was saying.


>     * 1 year ago I made a commit based on the then-latest master commit
>     * Today I'm creating a PR with that commit
>     * In order to be deterministic based on that commit, CI will have to use dependencies and checks from 1 year ago.

... or simply refuse to start CI at all if the PR's base commit is too old.

There are already sanity checks made before even attempting to run CI (like how the `by-name` checks don't even try to run if you have a merge conflict).  Deciding to refuse to even attempt to begin running CI doesn't need to be deterministic, of course.  OfBorg could be offline, after all!

So, to clarify, you can decide that it's not worth attempting CI for any number of nondeterministic reasons (merge conflict, OfBorg is offline, unpaid bills, intergalactic warfare, whatever) but once you attempt CI that attempt should be deterministically reproducible.

A simple "is the PR's base commit too old" check easily accomplishes this.

Side note: this problem with base commits is an artifact of github's wonky pull-request worldview.  In a merge-queue setup like most Gerrit installs use this problem can't occur (and you can't cheat your way around CI) because each commit is rebased and CI'd separately before merging.
