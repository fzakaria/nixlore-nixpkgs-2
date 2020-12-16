From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] indilib: add third party driver support
Date: Wed, 16 Dec 2020 21:35:42 +0000
Message-ID: <107062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107062
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Indilib upstream recently moved many of their astronomical equipment drivers to a separate repository that is built and linked against the core project. Since indi clients use XML files in $prefix/share/indi/ to discover what drivers are available on the system, a buildEnv wrapper to combine the indi core with arbitrary 3rd party drivers is necessary. This provides the framework for users to override indilib in other derivations to support their devices.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107062
base-commit: e35968b934f3a23ccc18ef636ae8111167a36233
