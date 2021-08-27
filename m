From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Fri, 27 Aug 2021 20:07:10 +0000
Message-ID: <135711.r740857770@nixpkgs.nixlore.dev>
In-Reply-To: <135711@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#pullrequestreview-740857770
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> After about 15 attempts to build `bsc` and run the whole testsuite in the same derivation, maybe I should split them?
> 
> That way I could debug all of the hard coded paths, etc in the testsuite without having to rebuilt the compiler every time.
> 
> Thoughts?

Sorry, but I'm afraid I'm against this. Mostly because almost nobody else I can think of does such a thing, and it's largely just a kludge to get `nix-build` to work more efficiently for the few people maintaining it. I don't advise doing such a thing just to make personal iterations faster. Such a scheme also makes it harder for third parties to understand why the expression is structured that way; occasionally people do come along and look at things, after all.

My suggestion for this is process is:

- Leave the testsuite off for now. We can fix it later in a further PR. It wasn't enabled previously and I don't consider this a regression for that reason.
- We should be fixing these things upstream in the bsc repo, and making our needs as clear as possible. Ideally, we should actually aim to fix as many of the "tidy ups" in `default.nix` here upstream, as well, outside of the testsuite. I had some changes to do some of this, but needless to say they've fallen by the wayside (for one, the whole build system could use a rewrite, basically...)
- Then, one of two things happens:
  - Any changes that need to go into `bsc` can be packported here, if we want the current release to pass CI. I suspect this will probably just mean applying a lot of `.patch` files that modify `./testsuite` and not much else.
  - Or, we can just wait until the next Bluespec release which will be in January (so version `2022.01`.) This will pick up those changes naturally. It also gives us a concrete window to aim for all changes to be upstreamed by.

I also think some of the problem can be fixed by investigating parallelism in the test suite harness too, but I haven't done so. Really, the whole bluespec build system needs a bunch of work. I think directing that effort upstream is better in the long run.

If you're happy just specifying `doCheck = false;` as I suggested above, I'm happy to approve this otherwise, I think. I'd at least rather not accept the `longTests` parts if they don't work; the smoke is just a single trivial compilation, so honestly I'd say just leaving that out is fine too.
