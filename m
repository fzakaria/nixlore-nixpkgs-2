From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 08:33:49 +0000
Message-ID: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Haskell Language Server uses a fork of `brittany` that compiles on GHC 8.10.*. In addition, `stylish-haskell` forgot to update their `Cabal` version bounds in the test suite, causing a hard-to-debug build failure.

Closes #97743.
Closes #97745.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97744
base-commit: 0e8da16ac7d21039b64a8db0dadd18592264ea0c
