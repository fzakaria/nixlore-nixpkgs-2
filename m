From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnumake:_move_$out/include/gnumake.h_to_dev_out?= =?utf-8?q?put,_remove_default_in=E2=80=A6?=
Date: Wed, 21 Jan 2026 13:07:03 +0000
Message-ID: <170712.c3778050650@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712#issuecomment-3778050650
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the changes here look good to me in general, but fixing the merge conflicts wasn't trivial. So an alternative is in:

- https://github.com/NixOS/nixpkgs/pull/482268

I also made the diff to the patches much smaller.

As for the concerns:

> Then we need to find out first. It would be pretty bad if it turns out it is actually needed for something and by removing it we break such a corner-stone package.

I asked a LLM reading the codebase of the source and it said:

------

### The Problem

GNU Make embeds `INCLUDEDIR` (typically `/usr/local/include` or `${prefix}/include`)
into the executable as part of the default search path for makefile includes
(`read.c:102-116`). In Nix, this creates a circular dependency: the `dev` output
depends on `out`, but `out` contains references to `dev` via this embedded path.

### Why INCLUDEDIR Is There

The directory serves two **unrelated** purposes:

1. **C Header Installation**: `gnumake.h` gets installed to `$(includedir)` for
   writing dynamically loadable extensions in C
2. **Makefile Include Search**: The same path is added to
   `default_include_directories[]` for finding makefile fragments

### Why It Doesn't Make Sense

- **C headers** (`.h` files) belong in `/usr/include` for `#include <foo.h>` in C code
- **Makefile includes** (`.mk` files) are unrelated and never installed there, especially under Nix
- GNU Make itself only installs `gnumake.h` to this directory, no `.mk` files
- No standard convention exists for installing makefile fragments to C header directories

This appears to be either historical confusion (both use the word "include") or
wishful thinking that never materialized into actual practice, at least in Nixpkgs.

### Why It's Safe to Remove

1. **No files to find**: Make doesn't install any `.mk` files to `$(includedir)`
2. **Wrong directory type**: C header directories aren't where makefile fragments live
3. **Redundant coverage**: The search path already includes `/usr/local/include` and
   `/usr/include` separately (lines 111-113)
4. **Real-world practice**: Projects use `-I` flags or project-local paths, not
   system C header directories

Removing INCLUDEDIR from `default_include_directories[]` eliminates the circular
dependency without breaking any legitimate use case.
