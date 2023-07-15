From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 08:23:22 +0000
Message-ID: <243607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*This commit does not affect eval (no drv-hash changes).*

###### Description of changes

This commit deduplicates the copy-pasted gcc mess in `pkgs/top-level/all-packages.txt`, replacing it with a single expression that branches based on the chosen version.

This exposed several bizzare behaviors in our historical gcc expressions (these bullet points are repeated [below](https://github.com/NixOS/nixpkgs/pull/243607#pullrequestreview-1531317608) alongside the code they refer to):

1.   The ISL version we are using jumps backward from 0.14 on gcc48 to 0.11 on gcc49, then forward again at gcc6. If gcc49 cannot use isl 0.14 why is gcc48 able to? I doubt this is right, but if it is there should be an explanatory comment, and I found none.

1. gcc6 bumps to isl 0.17 only if compiling for RedoxOS. This probably means that gcc6 is able to use isl 0.17 everywhere. If not, there should have been a comment explaining why RedoxOS is special here.

1.    gcc49 on Darwin uses gccStdenv because "build fails on Darwin with clang"; surely if that is the case then that is true for gcc48 as well, no?

1.    gcc49 overrides cloog to v0.18.0, but gcc48 doesn't. Again, very weird, probably somebody meant to override gcc 4.9 and all older versions, not just that one particular version.

1.    when cross-compiling, gcc6,7,8 override stdenv to gcc7Stdenv   because "gcc 10 is too strict to cross compile gcc <= 8" yet this   override was not applied to any other versions of gcc which are   "<= 8".  It's also odd that gcc7Stdenv is used rather than   gcc8Stdenv.

The best part about switch-on-version form is that oversights like the above *make the code more verbose* so they stand out.  Fixing these likely-bugs will make the code simpler and shorter.  In copy-paste-duplicated style the opposite is true: you get shorter code by *forgetting* to apply changes to all the versions that need the change!  **That's a perverse incentive.**

This PR does not attempt to change or fix any of these behaviors.  I have confirmed that it does not affect eval (same drv-hash) for all gcc versions on both `x86_64-linux` and `x86_64-darwin`.

###### Things done

- no change to eval on:
  - [x] x86_64-linux
  - [x] aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243607
base-commit: 66ce081fafa2dca0038006ec7c6482d7a11d13d8
