From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Thu, 05 May 2022 01:50:55 +0000
Message-ID: <170359.c1118090660@nixpkgs.nixlore.dev>
In-Reply-To: <170359@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#issuecomment-1118090660
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Author of #170569, all fair and I am more than happy to abandon that PR. It would have been nice to receive a poke though so that I could abandon it rather than notice this PR as a rebase conflict post-merge. '^^

Sorry by the terse response. 
My expression was almost complete, however I did not upload it because of real life issues.
Would be a waste of time to comment another code and end by copy-pasting my code above another one.

> 
> Overall, your expression is better and I think you are more competent with Nix than I am.

Many thanks for the compliments! But I am a novice, I have so much to learn.

> The test suite is only running for `harec` though and not `hare`, will send a PR. 

Initially I have not seen a `make test` on hare tree, only in `harec`. Thanks for notice this!

> Also, note that `hare release` relies on OpenSSH and Git being in `PATH`, whether we want to wrap them I am not sure as they are fairly big and not essential for most Hare usage.

As you have noticed, and also as I have read in [this blog post](https://harelang.org/blog/2021-11-22-hare-release/), `hare release` is completely optional, has two big dependencies **and** is strongly tied to git (while the author welcomes future VCSes). I was thinking in create a third entry point, something like `hare-full` containing these extras **and** such that it does not trigger an unnecessary rebuild.

However it would require a bit more complicated procedure. I can do that later...

> I am also not sure why you opt for maintaining a copy `config.mk` rather than rely on `makeFlags`

I prefer to follow/emulate most closely the upstream approach when including things to Nixpkgs. This way I can be sure that the build is going as they wanted.

The upstream project [suggests](https://harelang.org/installation/) to create a `config.mk` file and edit/populate it according to the local environment.
So I preferred this approach of "write the file" because it emulates that original intention. 
In other distros you would do this type of thing with a bunch of sed&awk, but in Nixpkgs you can use those utilities to write files on demand!

Indeed I have done something like this in [openmsx](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/emulators/openmsx/default.nix) before.
