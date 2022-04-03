From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Sun, 03 Apr 2022 19:42:29 +0000
Message-ID: <127115.c1086935259@nixpkgs.nixlore.dev>
In-Reply-To: <127115@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#issuecomment-1086935259
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that cross-compilation mostly exists for microcontrollers

There are tons of use cases for cross-compilation.  Here are two that you might not have noticed:

1. Cross-compilation allows Hydra to produce trusted `bootstrap-files` archives for platforms that it lacks physical hardware for.  The hashes of these trusted archives get embedded into nixpkgs [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/stdenv/linux/bootstrap-files).  mips64el will be added to this list as soon as #166879 merges, and I plan to work on mips32 and powerpc64 after that.

2. Cross-compilation lets you use machines that are readily-accessible with large amounts of memory and CPU (like x86_64) to do builds for architectures that are popular in routers and switches (like mips32/mips64).  This makes a big difference in development turnaround time.

There is a proposal (#21471) to make all compiles be cross-compiles, in order to avoid having two separate codepaths for every package.  Even if you don't use cross-compilation, planning for it helps clarify build-time/run-time distinctions quite a bit.
