From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [20.03] element-{web,desktop}: backport version bump & rename
Date: Fri, 24 Jul 2020 15:26:13 +0000
Message-ID: <93773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backports the rename of `riot-{web,desktop}` to `element` (#93134, #93303, #93308) that has happened during the update to `1.7`. Also added some warnings to advertise the use of `pkgs.element*` and to mention removed feature-flags (where the features are now available by default in `element`).

Rationale for backport: for the matrix subsystem on NixOS we've established a backport-by-default policy to remain up-to-date with the `matrix.org` infrastructure several months ago (previosuly we experienced compat-issues with their infrastructure occasionally). Several people (including me) from the Nix-matrix channel are already using `element-web` at `1.7` on NixOS systems (on both unstable and 20.03) without having any issues (while using and while migrating to it), so we currently consider this backport as doable.

cc @NixOS/backports @claudiiii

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
GitHub: https://github.com/NixOS/nixpkgs/pull/93773
base-commit: 076c67fdea6d0529a568c7d0e0a72e6bc161ecf5
