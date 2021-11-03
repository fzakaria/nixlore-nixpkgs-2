From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 16:39:38 +0000
Message-ID: <144253.c959688111@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-959688111
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > As written I've enabled the test suite. However, it is huge and runs for at least 2 h on my 10 cores and some single test are failing and need to be disabled. I guess it might be better to disable the full test suite? What do you think?
> > 
> > 
> > Let's disable the test suite for now. It is too big and not reliable. We still have a test in NixOS-QChem to catch basic errors.
> 
> That might be true, but the issue is that any packaging errors should ideally be caught before merge, not after. Do you expect a potential reviewer of future `pyscf` updates to know to go to NixOS-QChem, figure out how to run tests there against a PR, and then review? Vs the standard nixpkgs review process of `nix-review pr ...`?

I agree with you, but unreliable test suites are worse than (or as good as) not having a test at all. I would not expect that some reviewer uses an external test. I look at the NixOS-QChem tests as a fallback option, which catches the error at some point later.
