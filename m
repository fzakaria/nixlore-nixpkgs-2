From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 02:03:54 +0000
Message-ID: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Julia version 1.6.0 has just been released (https://docs.julialang.org/en/v1/NEWS/#Julia-v1.6-Release-Notes). This PR introduces `julia_16` and sets `julia` to be `julia_16`. It also modifies the update script, `update-1.5.py`, to now update versions 1.6.x. This means that `julia_15` will require manual updates in the future, but I don't anticipate that to be a common use case.

###### Things done

The `1.6.nix` derivation is based on the `1.5.nix` version with the following changes:
* Using nixpkgs's `gmp` instead of the vendored and patched julia version. Using the vendored `gmp` leads to errors (https://discourse.nixos.org/t/rpath-of-binary-contains-a-forbidden-reference-to-build/12200). Using the nixpkgs `gmp` may leave us open to this bug: https://github.com/JuliaLang/julia/issues/8286, but it seems minor. We are also using non-vendored versions for other packages that julia patches in small ways, eg. libgit2, libunwind, and pcre2.
* Patched `contrib/generate_precompile.jl` with an upstream fix. It just converts a hard error into a warning in the build/test process. This is contained in pkgs/development/compilers/julia/0001-reduce-precompile-failure-severity-to-a-warning-3990.patch.
* Added new dependencies to `LD_LIBRARY_PATH`:
  - curl
  - gmp
  - libnghttp2
  - libunwind
  - utf8proc
* Trim `buildInputs` to only the essentials.
* Set `enableParallelBuilding = true;` for faster builds.
* Remove `postPatch` hacks that are no longer necessary to get the test suite passing.
* Use `python3` instead of `python2` in `nativeBuildInputs`.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/118000
base-commit: b044cc3833b228eacbe4e64299856aa37893168e
