From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Fri, 17 Sep 2021 16:14:53 +0000
Message-ID: <130441.c921918774@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-921918774
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just came across this while trying to upgrade nixpkgs in one of my projects. There `nixpkgs.pkgsMusl.haskell.packages.integer-simple.ghc8104` used to work in the past just fine, and we used it Was that just by accident?

<https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743>

> I’ll try to build it with `pkgsStatic`. I admit that I didn’t understand the difference so far.

`pkgsMusl` uses native compilation with musl and links dynamically. `pkgsStatic` builds a cross toolchain and that has the same host architecture (and kernel) as the build platform, but uses static linking and musl (build will be dynamically linked and using glibc usually).

For haskellPackages this is means the difference between haskell deps statically linked, but system libraries (gmp, ...) linked dynamically to proper static binaries (with some limitations of course).
