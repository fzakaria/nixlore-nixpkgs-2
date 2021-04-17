From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Make cross stdenv with llvmPackages_7 and useLLVM work again
Date: Sat, 17 Apr 2021 15:51:40 +0000
Message-ID: <119717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119717
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes cross compilation work again when `stdenv.hostPlatform.useLLVM` is true and `llvmPackages` points to `llvmPackages_7`. There were the following problems:

* `libcxxabi` wouldn't evaluate for `useLLVM == true` since in that case `libunwind` would be passed as an argument. This PR makes `libunwind` an optional dependency of `libcxxabi` again and packages `libunwind` of llvm 7 as well.
* `lldClang` passed `--unwindlib` to `clang`, but this option was introduced for clang 9. This PR backports this change for clang 7 similarly to how it was done for clang 8.

`tests.cross.llvm.hello.musl64` now works again!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119717
base-commit: b2a1e04eed74af0be495ae078e12e5be97b89d1e
