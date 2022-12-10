From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 12:22:57 +0000
Message-ID: <187838.c1345253448@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#issuecomment-1345253448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > would that resolve your concern
> 
> Somewhat.

I will prepare a concrete proposal that will limit the use of `--offline` to builds that use `[patch]` stanzas.  I hope you can take the time to review it.  Marking this as draft in the meantime.

> > he motivating use is [patch] stanzas
> 
> Why is using `somedep = { git = "https://github.com/fork/repo", rev = "abc123" }` and adding the toml and lock to `cargoPatches` unsuitable?

Because you have to regenerate the `Cargo.lock` file; that has two problems:

1. Regenerating `Cargo.lock` files is an extremely-impure, extremely-not-hermetic operation.  It depends on the state of `crates.io` at the instant you regenerate it.  It isn't reproducible.

2. There are 962 packages in nixpkgs that use `buildRustPackage`.  If even 10% of them depend on `ring` (likely to be true soon if not already due to `rustls`) then that's ~96 lockfiles to regenerate, and 96 `cargoPatch` files.  I don't think we want to clutter up nixpkgs with that...

> We want people to use `cargoPatches` for packages in nixpkgs

For patching a "leaf crate" (`[bin]` crate), sure, absolutely.

However I don't think we want people using `cargoPatches` for widely-depended-upon library crates.  The amount of `cargoPatch`ing needed explodes combinatorially.
