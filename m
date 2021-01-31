From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sun, 31 Jan 2021 18:59:11 +0000
Message-ID: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Inspired by #100574 but we should worry about testing cross after because this is already enough. This is going to require some better upstream support for split outputs.

~~I left a comment in https://reviews.llvm.org/D28234. *If* that can go through, I'm happy to backport or just hack up `llvm-config` another way.~~ I made https://reviews.llvm.org/D99484, see the fairly long commit message there for more info.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
      - [x] llvm lld lldb clang-unwrapped libcxx libcxxabi compiler-rt libunwind lldClang for all LLVM versions that have it!
   - [x] macOS
      - [x] stdenv
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111487
base-commit: 17a8c9c4bfd9042b92b1d07d638a3dc1157b11d4
