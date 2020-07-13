From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Mon, 13 Jul 2020 21:57:51 +0000
Message-ID: <91689.c657813954@nixpkgs.nixlore.dev>
In-Reply-To: <91689@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#issuecomment-657813954
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong :-1: on this.

This breaks several packages and is fairly confusing since we mix up two distinct phases during a derivation's build **without** even updating the docs on this! Rather than modifying the build process for an entire ecosystem to get a single package fixed, we should discuss how to deal with it. A window of 5 days is too close for that IMHO.

Since we broke at least two more packages (`rls`, `ripgrep-all` and probably more) to fix a runtime bug of a package whose core-functionality worked fine, I'd prefer to revert this.

> Unless checking was disabled, cargo test
was executed without these build flags, meaning the binaries were
rebuilt and overwritten without the specified features.

I can think of three (unverified) ways to get this fixed:

* We can set build-flags during `checkPhase` as well to make sure that unused features don't get tested.
* We can copy the results from `buildPhase` to a different location and use that for `installPhase`.
* We can leave out the `rm` here (just a wild guess though):
https://github.com/NixOS/nixpkgs/blob/deb78151a9438fb202842d9dbe348365cfd767e0/pkgs/build-support/rust/default.nix#L222-L228
