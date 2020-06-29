From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Mon, 29 Jun 2020 20:07:06 +0000
Message-ID: <89563.c651331592@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-651331592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @kolloch since he may not have seen this issue.
> 
> Well-known points, but not stated in this issue yet:
> 
> Approaches using `cargo`'s vendoring support (`buildRustCrate`, `import-cargo`, etc.) Rebuild a lot of dependent crates between different Rust derivations, since compiled crates are not realized as separate output paths. Moreover if the vendored dependencies are not built a separate step, then changes to the derivation will also rebuild all the dependencies. (This is solved by naersk.)
> 
> Approaches using `buildRustCrate` solve these problems. However at the cost of having to generate a Nix representation of the Cargo metadata of the crate and its dependencies. While it is easy to use `buildRustCrate` directly with `fromTOML` on `Cargo.lock` and `Cargo.toml` for really trivial crates and dependencies, this does not work in the general case because e.g. features for dependent crates are only defined in their `Cargo.toml` files, which are not available during evaluation.
> 
> My question: is it acceptable to include derivations based on `crate2nix` in nixpkgs? The downside is that the generated `Crate.nix` files are large. But if `crate2nix` were to be accepted as a standard Rust packaging method in `nixpkgs`, the common parts of `Cargo.nix` could be imported to `nixpkgs` and what would remain is effectively the Nix representation of `cargo metadata` + checksums.

I had in the past a meeting with @kolloch and we discussed what the best way to implement this is. The idea is to share a Cargo.nix between all crates that we want to build as application to keep the expression size under control. We discussed this here: https://github.com/kolloch/crate2nix/issues/102
It's not ready yet unfortunately.
