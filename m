From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 22 Aug 2023 16:53:13 +0000
Message-ID: <240498.c1688579266@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1688579266
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we go through with this, part of the critical path for CUDA packaging will live outside of nixpkgs... are we ok with that?

Good question!

To me, the answer is yes -- if doing so provides us with added value which isn't outweighed by the downside.

I think that split outputs are well worth this maintenance cost, and that having the code outside Nixpkgs provides us with an opportunity to iterate more quickly than we might otherwise.

@Samuela @SomeoneSerge what are your thoughts on the following? Personally, I'd like to see this merged sooner rather than later, as it's hung out in review for some time (understandable given the size and scope of the PR).

#### Followup Questions

How comfortable are we with:

1. having the source for `cuda-redist-find-features` out-of-tree?
2. having the source on my personal account (@ConnorBaker) instead of a company account (@Tweag) or the community account (@nix-community)?
3. introducing code to bring about more features?

#### My Thoughts

> 1. having the source for `cuda-redist-find-features` out-of-tree?

I'm vaguely concerned by the fact that, as it is out-of-tree, it is not subject to the same review process as the rest of nixpkgs

However, I think that the code is simple enough that this is not a major concern.

I *am* concerned that it is not subject to the same CI as the rest of nixpkgs. I think that a combination of having CI run on the `cuda-redist-find-features` repo and including a derivation for `cuda-redist-find-features` in nixpkgs would be a good solution to this.

> 2. having the source on my personal account (@ConnorBaker) instead of a company account (@Tweag) or the community account (@nix-community)?

I have no issue with transferring ownership elsewhere :)

> 3. introducing code to bring about more features?

Without use of IFD, I don't know how else to do some of the things I've done or planned.

As an example of future work, I think it'd be neat if we were able to scan the redistributable libraries to find out what overrides they'll need, ahead of time, avoiding the need for us to track the majority of them manually.

This will become more important as we move towards supporting more architectures (mid-September) and a wider version of CUDA releases, given that overrides differ between relases and architectures.
