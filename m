From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 17 Jul 2021 09:52:22 +0000
Message-ID: <130441.c881869795@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-881869795
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @sternenseemann I'd like to do the following two things with this PR:

- correctly mark GHC as broken when compiling with musl and integer-simple
- remove the jobs from our [release-haskell.nix](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/top-level/release-haskell.nix) file that we know don't work (related to musl and integer-simple)

I meant to do this in https://github.com/NixOS/nixpkgs/pull/129606, but I couldn't figure out exactly what is expected to be working.  I'm hoping you guys would be able to help me out with this.

----------------------------------------------------------------------------

Looking at the latest Hydra evaluation for https://github.com/NixOS/nixpkgs/pull/129606, we can see what is not working for GHC musl integer-simple:

https://hydra.nixos.org/eval/1686753?filter=integer-simple&compare=1686725

Here's a summary:

- These are the jobs that are **correctly building**.  We most likely want to keep them in our Hydra jobset:
    - `pkgsStatic.haskell.packages.integer-simple.ghc8104.{hello,lens,random}.x86_64-linux`  (`pkgsStatic` implies musl, right?)
    - `haskell.compiler.integer-simple.{ghc884,ghc8104,ghc901}.{aarch64-linux,x86_64-darwin,x86_64-linux}` (these are non-musl.  it makes sense that they are compiling)

- These are the jobs that are just completely **failing to compile**.  These are the jobs that are showing up on our build report (like https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879521411).  This is mainly what I'd like to mark broken and remove from from our `haskell-updates` jobset as long as it is known not to work.
    - pkgsMusl.haskell.compiler.integer-simple.{ghc884,ghc8104,ghc901}.x86_64-linux

- These are jobs that are **timing out**.  Are these expected to work?  Or are they known to timeout?  Should I remove `aarch64-linux` from `hydraPlatforms`?  Is it even possible to selectively remove things from `hydraPlatforms` based on build inputs?  Should I instead just remove them from `release-haskell.nix`?
    - pkgsStatic.haskell.packages.integer-simple.ghc8104.{hello,lens,random}.aarch64-linux

- These are jobs where a **dependency failed to build**.  In this case, `libiconv` failed to build.  I was under the impression that it wasn't possible to build static libraries/executables for `x86_64-darwin`.  Are these expected failures?  Or are these expected to work (assuming `libiconv` builds).  Should I remove them from `release-haskell.nix`?
- pkgsStatic.haskell.packages.integer-simple.ghc8104.{hello,lens,random}.x86_64-darwin

---------------------------------------------

This is mostly for @sternenseemann, but maybe it makes sense for us to add a job like `pkgsMusl.haskell.packages.ghc8104.{hello,lens,random}.x86_64-linux`, since we have a similar job for `pkgsStatic` that is succeeding.  (`pkgsMusl` should succeed everywhere `pkgsStatic` succeeds, right?)

We should probably also have a separate job for `pkgsStatic.haskell.compiler.*.x86_64-linux`, since we sort of have one for `pkgsMusl`.
