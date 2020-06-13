From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add 'wasm32-unknown' to known targets
Date: Sat, 13 Jun 2020 06:32:38 +0000
Message-ID: <90223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#### This adds the support of  `wasm32-unknown` / `wasm32-unknown-unknown` like targets.

[WebGHC](https://github.com/WebGHC/wasm-cross) uses the `wasm32-unknown-unknown-wasm` target for the web-assembly cross compilation support for GHC/Haskell. But this can be used by any other tool chain doing web-assembly cross compilation.

**It is necessary to upstream this as it is not possible to make it work using overlays. (let me know if I am wrong)**

The `wasm` is meant to be different from the `wasi` / `wasm32-unknown-wasi`/ `wasm32-wasi` target (already present in nixpkgs), as it is a general web-assembly target, and is not tied to the [wasi](https://github.com/WebAssembly/WASI) specification.

`wasi` is an already supported cross-compilation target in nixpkgs. But for [WebGHC](https://github.com/WebGHC/wasm-cross) it cannot be used right now, as it is somewhat constrained interface. In future WebGHC might also move to using the `wasi` interface, but for the time being it uses a custom `musl` fork, and therefore chose to use a more general `wasm32-unknown` target for itself.

This is the first of the two PRs needed for upstreaming all the nixpkgs changes for wasm cross compilation support of WebGHC.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90223
base-commit: d45fd11a81fe150e4a1f98f132f49863354b5e60
