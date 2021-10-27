From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Wed, 27 Oct 2021 05:03:14 +0000
Message-ID: <141229.c952540961@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-952540961
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary so far:

1. Referring users to the matrix channel for R support, including requesting fixes to packages marked broken.
2. Establish a github issue label for people who don't know about the matrix channel, and for genuine issues that need fixing.
3. We set up maintainers infrastructure for the rPackages tree. Unmaintained packages will be NOT be marked as broken if they happen to be breaking. Maintainers of a package are expected to either fix the package or mark it broken within a grace period (maybe 7 days).
 
I agree that the hydra logs are very valuable for fixing builds, particularly because you can see if the package you care about is actually broken or whether a dependency is causing the problem, without having to run anything locally. Most of the packages I have patched up were easy fixes once I had the error log.

Having all those steps along with automated updating of CRAN would make Nix a very nice place to work with R. 

I also think having maintainers for the R package tree would be good for #93883, because we know who is responsible for keeping a package up to date and functional. If the maintainer has to pull out, the package can be marked as broken until a new maintainer is found. It could also allow arbitrary git repos outside of github maintained by hand.
