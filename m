From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Wed, 08 Feb 2023 12:52:05 +0000
Message-ID: <211526.c1422547455@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1422547455
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The best alternatives that I can think of

We could teach `fixDarwinDylibNames` to also replace `@rpath/<dylib_basename>`, which would work for anything that uses GPRBuild to link dylibs on Darwin.  That would, however, force a rebuild of everything that transitively depends on `fixDarwinDylibNames`, and since that includes the `clang` version in the Darwin stdenv, that means rebuilding a lot of Darwin packages.

Alternatively, we could add a new package (e.g. `fixGPRBuildDarwinDylibNames`) that just does replaces `@rpath/<dylib_basename>` references, and depend on that.  That avoids the mass rebuild, but means a second package that wouldn't really be warranted were it not for the mass rebuild consideration.

Both of these are better than my initial style of fix, since you would have to replicate that fix in any other GPRBuild project that first builds one dylib, and then builds another dylib or executable that depends on that first dylib.

After testing, though, while the above change works for the `xmlada` package, it doesn't immediately work for the `gprbuild` package, because that builds both a shared library (`libgpr.dylib`) and multiple executables (`gprbuild`, `gprlib`, `gprbind`), and the `fixDarwinDylibNames` hook only picks up files named `*.dylib`.  Adding something to auto-detect the executables and handle them appropriately should be straightforward enough.

I should be able to post an update using a new `fixGPRBuildDarwinDylibNames` within the next day or so.
