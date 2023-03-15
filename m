From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 15 Mar 2023 18:52:17 +0000
Message-ID: <209870.c1470599827@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1470599827
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, can you advise on the best way to ensure that every Hydra build of `stdenv` also builds `tests.stdenv.gcc-stageCompare`?

This contains an important test that was part of `gcc.drv` before this PR.  Now it is in a separate derivation which can be built in parallel with all the other things that depend on `stdenv` instead of *before* them (serially).  This dramatically reduces the amount of time needed to rebuild stdenv (by ~20%-25%).  However this means that we need to explicitly schedule it as a job since nothing depends on it.
