From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Mon, 22 Aug 2022 21:30:19 +0000
Message-ID: <187919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The headings for the Rust section are structured incorrectly in two ways:

1. The section "Compiling non-Rust packages that include Rust code" is totally specific to `buildRustPackage`.  It should be a child of the "Compiling Rust applications with Cargo" section.
1. The section "Setting up `nix-shell`" is totally specific to `buildRustCrate`.  It should be a child of the "Compiling Rust crates using Nix instead of Cargo" section.

###### Resulting header outline
```
# Rust

## `buildRustPackage`: Compiling Rust applications with Cargo
### Importing a `Cargo.lock` file
### Cargo features
### Cross compilation
### Running package tests
#### Tests relying on the structure of the `target/` directory
#### Disabling package-tests
#### Using `cargo-nextest`
#### Setting `test-threads`
### Building a package in `debug` mode
### Custom `build`/`install`-procedures
### Building a crate with an absent or out-of-date Cargo.lock file
### Compiling non-Rust packages that include Rust code
#### Vendoring of dependencies
#### Hooks
#### Examples
#### Python package using `setuptools-rust`
#### Python package using `maturin`

## `buildRustCrate`: Compiling Rust crates using Nix instead of Cargo
### Handling external dependencies
### Options and phases configuration
### Features
### Setting Up `nix-shell`

## Using community maintained Rust toolchains
### Using Rust nightly with `nix-shell`
### Using Rust nightly in a derivation with `buildRustPackage`
```
See also: #187921, #187922

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187919
base-commit: 7913ebc8c3f1051732d21309e9534d89d16c02db
