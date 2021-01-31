From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Sun, 31 Jan 2021 21:54:55 +0000
Message-ID: <105439.c770457632@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770457632
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer it so that hydra does not try to build it on darwin which saves some build time.

What is the procedure for deprecating a package for a platform? Is it up to the maintainer(s)? (Full disclosure: I would prefer to have both linux and darwin nixpkgs available).

The PRs have already been ready for Bazel 3.7.2 and 4.0.0 for Linux, it has been the darwin package blocking things.

There seem to be some fundamental underlying Nixpkgs Darwin stdenv limitations or issues that it may not be possible to resolve. See: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770455943

The summary of the situation on Darwin is:
* A low-level change in `pkgs/build-support/bintools-wrapper/default.nix` may have had unintended side-effects on the Darwin Bazel package. Not sure where the best place for the fix for this should be.
* There may be some changes to modern Bazel which cannot be built with the Nixpkgs Darwin stdenv. This would really be a shame, but it might be the limits of what can be done with the open source code that Apple provides and the limits of what the Nixpkgs Darwin stdenv is capable of building. I'm not familiar enough with the low-level Apple toolchains to make a call on this though.

@mboes @jonringer Any thoughts?
