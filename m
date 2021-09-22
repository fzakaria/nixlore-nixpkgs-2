From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Wed, 22 Sep 2021 20:26:26 +0000
Message-ID: <126713.c925303962@nixpkgs.nixlore.dev>
In-Reply-To: <126713@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#issuecomment-925303962
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to ensure this PR won't break too much tests, i choose a recent commit already built by Hydra to extract the list of successfully built tests. I then rebased this branch on top of this commit and fixed this PR until all tests work.

The chosen Hydra evaluation is https://hydra.nixos.org/eval/1702797 (commit 09cd65b33c5653d7d2954fef4b9f0e718c899743). I then extracted `613` tests (only successful x86_64 tests).

And after several iterations, all of these `613` tests have been successfully built on top of this PR :tada:

@blaggacao I pushed two `fixup` commits containing several fixes that have to be integrated into your original commit (two other commits are fixing tests because of some type changes). Could you rebase your branch (of course, do not hesitate to ask me any question)?

I'm now pretty confident this branch could be merged without breaking too many tests:)
We would still need to keep an eye on Hydra once merged...
