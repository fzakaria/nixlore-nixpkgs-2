From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: use `Generic` as system name for Redox in cmakeFlags
Date: Tue, 11 Aug 2020 03:14:04 +0000
Message-ID: <95129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95129
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`cmake` does not recognize Redox, but builds still work if the system name "Generic" is used. As far as I know, there are two ways to fix this. I chose the second.

1. Send a patch to upstream `cmake`. If accepted, Nixpkgs would eventually need to update to a new `cmake`, causing a massive rebuild.
2. Refer to Redox as "Generic" in mkDerivation's cmakeFlags. Note that this must be done in mkDerivation because it forcefully appends `cmakeFlags` with the system name. This avoids a big rebuild, and allows the Nix expressions to match the build scripts Redox is currently using to package things.

###### Things done

Use "Generic" as the system name for Redox in cmakeFlags. My understanding is that this shouldn't cause a mass rebuild for anything but Redox.

This change is required for cross-compiling llvm to Redox, which is a dependency needed to build the Redox operating system.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95129
base-commit: 0ea35cf25cb42304dfadf9c6ceb590f1d9c3ad8c
