From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rust nondeterminism
Date: Sat, 30 Apr 2022 13:49:50 +0000
Message-ID: <170981.c1113992331@nixpkgs.nixlore.dev>
In-Reply-To: <170981@nixpkgs.nixlore.dev>
References: <170981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170981#issuecomment-1113992331
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Reproducible builds" is literally the banner claim on nixos.org.  This is [well understood](https://reproducible-builds.org/) in the industry to mean bit-for-bit determinism.

rustc does attempt to provide reproducible builds and even has a [label](https://github.com/rust-lang/rust/labels/A-reproducibility) in their issue tracker for bugs that break them.  Of course upstream may have bugs from time to time, and Rust's macro system may be powerful enough that you could make a nondeterministic crate even in the Nix sandbox.

codegen-units is not really very similar to `make -j`.  Cargo, Rust's own build system, does not change codegen-units based on its `-j` parameter (and, accordingly, buildRustPackage does, probably safely, set the -j parameter to cargo to $NIX_BUILD_CORES).  buildRustCrate-based builds normally get the type of parallelism that cargo gets by building each crate in a separate Nix build.

I think what you want to argue for, if you want faster build time at the expense of run-time performance, is defaulting codegen-units to 16 as rustc and cargo do (or equivalently omitting it from the command line when not specified).  I don't know how LLVM actually decides how many threads to use for code generation, but it clearly is not using this parameter - it defaults to 256 in *incremental* builds!  As far as I know this would be just as deterministic as setting it to 1 - the only problem is with setting it to a nondeterministic value - and it seems reasonable enough to me to use the default from upstream (who presumably have a pretty good idea of the tradeoffs).

For what it's worth, in the single case I benchmarked, the difference between codegen-units=1 and codegen-units=16 was a bit less than a factor of 2 of build time on my 24-core machine.  I don't have a great test handy for executable performance.
