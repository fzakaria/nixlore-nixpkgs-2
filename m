From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 01:58:07 +0000
Message-ID: <240433.c1612321053@nixpkgs.nixlore.dev>
In-Reply-To: <240433@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#issuecomment-1612321053
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the previous stage labels and pushed an updated branch. I think I also fixed the ofborg failure.

> I've counted 9 stages.

The big difference is the addition of a “build libc” stage as stage 2, which I had to split into separate stages because I need to use the newly built Libsystem to build CF. (Neither exactly take a while to build though.) The other addition is the sysctl stage. It was needed to break an infinite recursion if I tried to build in stage 1 proper.

> By any chance, do you know: Is this slower or faster to bootstrap?

I haven’t done benchmarks comparing complete rebuilds, but I doubt it’s faster. As part of the decoupling from the bootstrap tools, I end up rebuilding everything in them. Everything in them. This was done to work around having older versions of some required tools, but it also makes the build cleaner because it can rely on not having bootstrap tools binaries leak in via the path. It also uncovered #237348.

It also builds more things. cctools is included in the final overlay. To make sure that `nix build nixpkgs#darwin.cctools^man` provides correct man pages, they need to be built during the bootstrap. That means building LLVM man pages, which pulls in a bunch of Python stuff. Most of it is pretty quick to build, but the cost is obviously non-zero. There’s stuff to build where there wasn’t any before.

And that’s not even getting to LLVM 16. LLVM 16 has tests, and it runs them. That helps ensure everything is actually functioning properly (which did uncover a problem with `llvm-lipo`), but they take a while to run. I looked into only running them once, but trying to override llvmPackages.(lib)llvm doesn’t seem to work. The overriden version gets built, but so does the original. I sunk way too much time into that before accepting that it was going to run the tests twice.

Oh, and I have to build `system_cmds` for the final output, though it’s quick. The stdenv detects your OS version to determine whether or not to use a response file. This is due to the clang 16 issue mentioned above, which I suspect is similar to #119779 but not reliably reproducible. The easiest way I can reproduce is trying to build GHC.
