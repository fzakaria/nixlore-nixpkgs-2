From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 16 Aug 2023 03:08:22 +0000
Message-ID: <235230.r1579730188@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#pullrequestreview-1579730188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably should have titled this PR "add test suite **and fix our broken parser so it passes the tests**".

This was a lot of work.  Very boring and tedious work.

> The general principle for me is that it is fine for either us or GNU config to reject something the other accepts, but they shouldn't both accept something and normalize it in a different way.

That is what this PR does, with three clearly enumerated exceptions (see below).

> For the `system` field GNU config and us already agree, right?

Without this PR?  No, not even close.

The most glaring disagreement is nixpkgs' most-popular platform: `x86_64-linux`!
```
$ /nix/store/vqs7rm7vn8v3ja3sar609zlg6xd2zczh-gnu-config-2023-01-21/config.sub x86_64-linux
x86_64-pc-linux-gnu

$ nix-instantiate --eval --expr \
  'with (import ./lib).systems; (elaborate { system = "x86_64-linux"; }).config'
"x86_64-unknown-linux-gnu"
```
Although nobody really cares what vendor you use in a triple, this points out one of the problems with the knee-jerk "we'll just canonicalize everything and the world will be happy".

These commits in this PR are needed in order to fix our parser in the sense of the general principle stated above:
```
lib/systems: add vendors.solo5
lib/systems: fix vendor fallback logic
lib/systems: fix abi inference for aarch32-linux
lib/systems: add vendors.{ibm,xilinx}
lib/systems: default arm-apple-linux to -gnu ABI
lib/systems: add and check valid kernels for each abi
lib/systems: handle Solaris properly
lib/systems: add kernels."", distinct from kernels.none
lib/systems: rename vendors.none -> vendors.""
lib/systems: replicate cygwin/msvc parsing hack when unparsing
```
The general principle you state is the same one I use, except I would add:

- We shouldn't reject a triple that GNU config accepts unless we reject *every* triple involving one of its coordinates (e.g. `amiga-*-*`, `*-motorola-*`, and `*-*-vxworks`).
- Rejecting a triple we *previously accepted* should use the same `lib.warn`-for-one-release-cycle approach taken by all other breaking changes to `lib`

Once we accept a coordinate value, we shouldn't pick and choose which triples it's allowed in -- that decision is made upstream, in GNU config.

The only valid reason for rejecting a coordinate value should be "nobody's added it yet".  Now that we have a test suite, if somebody submits a PR to add a coordinate value and it passes the tests, the "burden of proof" should be on anybody opposed to merging that PR.  The goal here is to outsource policy decisions as much as possible, so we make as few of them as possible.  If you don't like the fact that `sony` is a valid vendor, the way to change that is by submitting a patch to GNU config.

Note that <a href=https://github.com/NixOS/nixpkgs/pull/235230/files#diff-4b29f5424606aa63e8fa177d0e654f14aa73b28befe04cd479ed84428f1c52e9R55-R62>in order to prune the test searchspace</a> the test suite currently *does not* check whether we "reject too much".  I would like to remove this pruning once I figure out how to make the tests run acceptably fast without it.  In the meantime: if a parser bug is causing us to "reject too much", fixing that bug will never be a breaking change for out-of-tree code.  The same can't be said for a bug which causes our parser to "*accept* too much".
