From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Mon, 02 Nov 2020 17:31:15 +0000
Message-ID: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make ghc buildable on hydra for `aarch64`.

It's currently failing with `Output limit exceeded` https://hydra.nixos.org/build/129487354#tabs-summary
Hydra only allows outputs up to 231 NAR bytes.
The new `ghc8102BinaryMinimal` is 2136668000 out of 2147483648 bytes; ~10M under the limit.
This is achieved by removing the documentation and the profiling objects, neither of which are used for bootstrapping.

I have a build of GHC 8.8.4 in that's in progress.

TODO
 - [x] finish compilation of ghc884
 - [x] inline docs

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/102504
base-commit: f516d8169c3eb6479e31b7dfb213572b434543f7
