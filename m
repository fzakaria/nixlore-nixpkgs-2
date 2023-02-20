From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 20 Feb 2023 01:36:23 +0000
Message-ID: <209870.c1436177362@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1436177362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push should (fingers crossed) pass all the `-small` tests on Hydra.  If/when it does, please do *not* expand the jobset.

I received a whole bunch of useful feedback at our meeting, which I'll be working through over the course of the next week, and the `-small` jobset is probably the right scale for testing that.

The latest push implements only one recommendation from the meeting, but (until the current Hydra build finishes) reverts it (see last commit):

- When I initially wrote this PR I made the changes conditional (i.e. controlled by boolean flags) since it is always guaranteed that you can flip off a boolean flag whereas reverting a merged commit is not always easy.  I did this because I thought that would make the PR less risky to merge and easier to review.  After hearing from reviewers, the exact opposite is true.  So 455905952362d457d9f2ca313e2c5aae38fc9a29 removes all the conditionals.

I'll summarize and start working on all the other feedback (there was quite a bit) on Monday or Tuesday.
