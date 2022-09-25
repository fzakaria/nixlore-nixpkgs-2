From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 25 Sep 2022 07:15:36 +0000
Message-ID: <183072.c1257136886@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1257136886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn, sorry, my [comment](https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1255771981) was not only abrupt but also wrong.  I apologize on both counts.

There *is* a way to print all collisions while still being maximally lazy and incurring only constant overhead.  And it is, in fact, very slightly more efficient than 99da193 due to the way the Nix interpreter works (the complete set of names in an attrset is evaluated strictly whenever any of them is accessed for the first time).

Please see my latest push 037cf2fad190.

The trick is to use `builtins.intersectAttrs` builtin which can intersect attrset names in O(n) time (they are stored internally as sorted lists) rather than the O(nlogn) best we could hope for using interpreted Nix code, or the O(n^2) in 90ab9cb.  `builtins.intersectAttrs` is C++ code, so the constant factors are better too.

Here's an example of what happens if you revert bf4312de3eb33c4967c32cdf123a2d97edeb1e4a and add an attribute named `toilet` to `nonPackageJobs` in `release.nix`:

```
$ nix-build pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-linux
error: unionOfDisjoint: collision on stdenvBootstrapTools; complete list: stdenvBootstrapTools toilet
```
