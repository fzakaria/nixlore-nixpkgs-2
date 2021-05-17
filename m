From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 17 May 2021 19:40:45 +0000
Message-ID: <122158.c842582187@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#issuecomment-842582187
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to look at my own attempt at this:
> 
> https://github.com/alyssais/nixpkgs/blob/import-cargo/pkgs/build-support/rust/import-cargo.nix
> 
> With my version, I was able to convert every single package in Nixpkgs (as of December) to it. But to get around Cargo's annoying handling of workspaces, I had to patch Cargo ([rust-lang/cargo#9024](https://github.com/rust-lang/cargo/pull/9024)), and upstream didn't seem interested, which soured me on the whole thing.

Thanks for the pointers! I’ll try to have a look tomorrow.

> One thing I did that I think you should do here is make an importCargo function that returns a setupHook, which would make it possible to use outside of buildRustPackage (important for packages that are written in multiple languages).

I think that this should already work with the hookification of `buildRustPackage` that I did earlier this year. `cargo-setup-hook` picks up the `cargoDeps` in multi-language derivations and `importCargoLock` should work as a drop-in replacement for `fetchCargoTarball`.  But I’ll test this tomorrow to ensure that it works properly.
