From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make versionned llvm packages discoverable
Date: Sat, 06 Mar 2021 20:05:01 +0000
Message-ID: <115288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115288
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Someone I know spent hour trying to hack pkgs.clangStdenv to use pkgs.clang_11 because they didn't know llvmPackages_11.stdenv existed. I would like to make the versioned attributes to llvm more discoverable by
* adding recurseIntoAttrs to versionned llvmPackages attrbutes
* creating `clang${n}Stenv` aliases mimicking `gcc${n}Stdenv`

Potentential drawbacks I can think of
- not much more is built by hydra because hydra already builds the versioned attributes for clang, and clang more or less depends on everything in llvmPackages
- this clutters the package search results

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115288
base-commit: 109d6b3bdbac150c23ac134682c591c679e20a5b
