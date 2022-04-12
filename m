From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust crate builder ignores `cargo:rustc` directives from build.rs
Date: Tue, 12 Apr 2022 08:01:22 +0000
Message-ID: <119382.c1096305859@nixpkgs.nixlore.dev>
In-Reply-To: <119382@nixpkgs.nixlore.dev>
References: <119382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119382#issuecomment-1096305859
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this is related to:

https://github.com/rust-lang/rust/blob/8c1fb2eb23964b56bd279b12aa925935d8559870/compiler/rustc_codegen_ssa/src/back/link.rs#L1811-L1814

When I build a certain crate with `cargo -v`, I get rustc commands like:

```
rustc --crate-name my_dep ... -l foo
rustc --crate-name my_root ... --extern my_dep=...
```

It appears the crate2nix-generated `buildRustCrate`s give rustc commands like:

```
rustc --crate-name my_dep ...
rustc --crate-name my_root ... --extern my_dep=... -l foo
```

This results in a link command of `cc my_root.rlib -l foo my_dep.rlib` rather than `cc my_root.rlib my_dep.rlib -l foo`, since `-l foo` is now a "local dependency" for `my_root`.
