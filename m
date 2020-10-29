From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Thu, 29 Oct 2020 16:54:19 +0000
Message-ID: <101933.c718885530@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718885530
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have to admit that I do not really know how to get all the other tests done locally before issuing a pull request.
> 
> What tests?

 The CI tests that are run when issuing a pull request.

> 
> > My pull request also works for me locally and I get a working binary from my pull request.
> 
> So how do we explain [@SuperSandro2000's results](https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718037705) saying it won't build for them?

My best guess then is that there is a difference between `nixpkgs-review pr 101933` and `nix build -A julia_15`.
What makes it even more confusing though is, if I do `nixpkgs-review rev 50866d2dcbd258b0e17186537e07a13727b56b65` on my machine, it drops me in a `nix shell` with a working version of julia 1.5.2. 
> 
> > I then tried to compile #98043 and that compiles for me locally.
> 
> So You say it compiles for you but then again someone else says my PR won't compile for them: [#98043 (comment)](https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-717624363)

Effectively yes. I pulled in your pull request into my local repository, swapped to the branch with your pull request and did `nix build -A jullia' and that produces a binary that I can use. Am I doing something wrong here?

> 
> How do you test your builds? Do you do a checkout of the PR? Do you use `nixpkgs-review` (It's the best way to do it)?

I check out my PR and then do `nix build` and see what the output of that is. I also usually run the binaries that are found in `result`. I have never heard of `nixpkgs-review` before. It's not mentioned in the manual when talking about adding packages to `nixpkgs`, so I missed it. Thanks for the pointer.

Edit: Could it be because I have `  nix.useSandbox = false;` set? I remember having had issues with building `julia` without that before.
