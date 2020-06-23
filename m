From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Tue, 23 Jun 2020 08:38:02 +0000
Message-ID: <91342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to update the `transformers` Python package. However, newer versions require the `tokenizers` Python package. This package is quite interesting by itself:

* It main package is implemented in Rust.
* It also contains some Python files.
* It uses the Rust `pyo3` crate for binding Python.
* Rust `pyo3` needs Rust nightly.
* We can't just use `RUSTC_BOOTSTRAP`, since `pyo3`s build script checks the actual version.

So, to actually make this work I chose to:

* Use `buildRustPackage` as the main driver, so that Rust crates are properly vendored.
* Use `maturin` to build a Python wheel from the combined Rust + Python sources.
* Use `pip` to install the wheel in the right location.

I had to patch the build script of the vendored `pyo3` to remove the explicit Rust version check or it is not happy with the `RUSTC_BOOTSTRAP` cheat code.

As icing on the :cake:, the tests attempt to download some vocabularies. So, we have to put them in place ourselves for purity.

~~I haven't been able to test this on macOS yet, it will probably need `Security`.~~ Builds without issues on my MacBook.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91342
base-commit: 0a9d9946ed3e1ec526848db2f77f2dc978b46bb5
