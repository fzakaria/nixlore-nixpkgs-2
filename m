From: "dotkrnl" <dotkrnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vim_configurable: restore python derivation overriding
Date: Tue, 17 Nov 2020 19:07:15 +0000
Message-ID: <104077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104077
X-GitHub-Login: dotkrnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

In the current Vim, the Python support can be implemented by linking to the Python library, e.g., `lib/libpython3.8.dylib` on darwin.  The [previous workaround](https://github.com/NixOS/nixpkgs/commit/f43446c9ca382e8d50901b409080171a2087f630) of wrapping Vim to prefix `$PATH` is not sufficient anymore.  Since in the current Vim, the Python interpreter is no longer invoked, but instead, the dynamically linked library is used, in which only the original Python modules are loaded, causing plugins to fail to load their required Python modules.

Experiments show that, however, it is controlled by the `$NIX_PYTHONPATH` environment variable, as in [development/interpreters/python/wrapper.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrapper.nix).  In this commit, we add the required environment variable to the wrapped Vim workaround [as previously proposed](https://github.com/NixOS/nixpkgs/commit/f43446c9ca382e8d50901b409080171a2087f630).  So that the Vim plugins can use Python modules in the specified Python derivation.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104077
base-commit: 821b34edaf9911481ad4dd5de6bea43739f578be
