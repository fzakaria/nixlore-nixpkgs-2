From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sat, 04 Nov 2023 21:31:38 +0000
Message-ID: <233628.c1793559664@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1793559664
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased to fix the merge conflict, and I've [also](https://github.com/NixOS/nixpkgs/compare/576274227287a3d630245406746bcfb3a1f07c68..c0d3cbb3592694d5062b68909dc38d3a0ffd426a):

- Simplified the logic for looking up values from `args.rust` falling back to `args.rustc` falling back to a default.
- Added an assert so that it's not possible to pass `args.rust` (the new name) and `args.rustc` (the old name) at the same time.
- Fixed `rustcTargetSpec` referring to a non-existent `rustcPlatform` that was left over from a previous iteration.

All suggested by @Ericson2314.
