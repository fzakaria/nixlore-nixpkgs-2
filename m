From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use default cabal verbosity
Date: Tue, 21 Sep 2021 21:48:16 +0000
Message-ID: <138829.c924411194@nixpkgs.nixlore.dev>
In-Reply-To: <138829@nixpkgs.nixlore.dev>
References: <138829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138829#issuecomment-924411194
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR. Sadly I fear this might not be a good idea, or at least I would need more convincing.

Let me explain my concerns: We haskellPackages maintainers spent a lot of our time debugging failed package reports (on hydra or our systems). Long build times are the biggest factor making this job tedious. Rebuilding a package with an added verbosity flag would cost us additional time at two points: first, we need to build with verbosity on and then after successful build when we build again without the verbosity flag. And imagine e.g. a failing aarch64 build, where we have no own machines to debug. We would need to commit the flag to nixpkgs to get the verbose output from hydra, that would just be terrible.

So for this change to make sense we need to either argue that a) the default verbosity is really costly or b) it is nearly never necessary for debugging. I don‘t belief that  a) is true.

Regarding b) I would need to see a side by side comparison of a package build with and without the flag. Information I regularly rely on for debugging are configureFlags, cabalFlags and the component graph listing all dependencies with their versions. Others might rely on different infos. I am pretty sure that the component graph only gets displayed with the verbose flag and it’s really useful when chasing version mismatch problems.
