From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networking-ts-cxx: init at 2019-02-27
Date: Thu, 14 Jan 2021 23:41:07 +0000
Message-ID: <109412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109412
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Although this entire package is actually included in the [asio library](https://github.com/chriskohlhoff/asio), which is already present in Nixpkgs, there is a valid reason for introducing it as a standalone package:

The headers implement a proposed C++ standard for networking. asio in fact provides these interfaces, but namespaced under asio, which leaks implementation details. Until [this issue](https://github.com/chriskohlhoff/networking-ts-impl/issues/17) is resolved, we are best off using this generated code as it's unclear how to get asio to export the exact interface from the standard ourselves.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/109412
base-commit: 3be09b94fb98961eff4d98749c74db311f931bd2
