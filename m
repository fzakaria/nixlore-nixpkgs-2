From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 06:20:17 +0000
Message-ID: <98813.c699437248@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699437248
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I think executables that have been removed from the source will be grabbed by the installPhase so might not be removed from the package output.

`cargo clean -p SPEC` could be used to (only) clean the main package, which would avoid such left-overs.

> I hope this isn't too controversial. Right now if you make any change to your rust source (including any non-source files)

I don't know. This feels like an invitation for people to disable sandboxing, which will lead to more breakage of Nix' model [1] and potentially more incorrect PR submissions. As @zowoq says, there are proper solutions to this. E.g. `buildRustCrate`+`crate2nix` build every transitive (crate) dependency as a Nix derivation, giving you fully incremental builds. As a bonus, build outputs are shared between projects. We have been using `crate2nix` with a binary cache in CI over year and it works great.

I would prefer to see crate2nix added to nixpkgs (ping @kolloch, any objections?) and steering people who need incremental builds in that direction.

[1] Which `buildRustPackage` already is, since it doesn't use proper fixed-output derivations.
