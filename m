From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: disable incremental build
Date: Thu, 25 Mar 2021 07:43:21 +0000
Message-ID: <117277.c806437599@nixpkgs.nixlore.dev>
In-Reply-To: <117277@nixpkgs.nixlore.dev>
References: <117277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117277#issuecomment-806437599
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `codegen-units` to `1` causes the rust compiler to run whole-program optimizations more aggressively, as the whole code is in the same codegen unit, and thus optimized all at once.
> 
> Incremental builds don't make sense for builds using Nix.

Incremental builds: agree.

codegen-units: have you timed the build time difference and the performance difference for some large projects? Changing the default has an impact on every user of `buildRustCrate` and some may prefer more parallelism. So, it would be nice to see a convincing argument why the default should be changed as opposed to using `extraRustcOpts` for people who prefer to use fewer codegen units.
