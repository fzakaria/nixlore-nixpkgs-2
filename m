From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 14 Jan 2023 02:33:18 +0000
Message-ID: <209870.c1382639679@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1382639679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push d29a0268a239f1ece6e1a40c1ad79b66b6deea6c eliminates all extra builds, even the small packages.  Now the only additional build (except for trivial `wrapper`/`linkFarm` packages) is `libmpc`, which we *want* to rebuild, because previously our final `gcc` was linked against a `libmpc` that was compiled by the `bootstrapTools`.  Now it is linked against a `libmpc` that was compiled by `nixpkgs`' `gcc`.  But of course in order to do that we have to build it once more.

Note that the build includes both `xgcc-11.3.0.drv` and `gcc-11.3.0.drv`.  Each of these derivations compiles gcc *once*.  Current HEAD builds `gcc.drv` once, but internally that derivation compiles gcc *three times*.

Only things left to do:

- [ ] Final cleanup/commenting pass
- [ ] Add `stageCompare` (i.e. gcc "stage" 3, which is really the `checkPhase` of stage2)
  - I may do that in a separate PR, to be reviewed concurrently but merged simultaneously, since this PR will likely take a long time to review.
