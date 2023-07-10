From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Mon, 10 Jul 2023 05:49:48 +0000
Message-ID: <240498.c1628272479@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1628272479
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, this is huge (no pun intended xD)!

You're right, there was a fair amount of scope creep as I was working on this. It needs to be split up.

> I suppose this PR is to be reviewed later, after you mark it ready?

Yep! I try not to mark PRs as ready for review until I'm near-done or want to make it a collaborative effort/trigger some CI checks.

> Just a comment before then: it seems like this change deals with aarch64 support, cross-compilation support, and splayed outputs support at once. When we start merging this, it might be easier to merge in smaller chunks?

Definitely! I can see a few different components in this:

- Multi-output CUDA redistributables
  - The actual goal of this PR
- Multi-arch support
  - Support for just Jetson is a specific code-path in the more general multi-arch support feature
- Cross-compilation support
  - Implemented through splicing

> I'd also be wary of exposing `addBuildInputs`&c as attributes: `pipe` looks like a great improvement compositionality-wise, but it's also important that our codebase doesn't end up looking alien to a randomly sampled nixpkgs maintainer. I think this usage of `pipe` is kind of similar to that of the module system's `lib.mkMerge`, which we might be able to move to in time.

I haven't played much with the module system -- most of the inspiration I took came from utility functions the Haskell packaging has: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/lib/compose.nix.

There's a lot of boilerplate in what's being done in the overrides which is why I started introducing those abstractions.

As I was writing some of this code I caught myself trying to make everything point-free (a bad habit from my Haskell tendencies).

You're right of course that `addBuildInputs` and friends should be much more limited in scope.
