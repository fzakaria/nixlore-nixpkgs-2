From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 13:06:59 +0000
Message-ID: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When I first wrote this package I didn't fully understand how versioning worked in nixos, and I didn't realize the -unstable would end up in the package name rather than the version string. I added unstable because there was no official version tag, however yaxg is actually stable, and hasn't had a change since 2018. This change simplifies installing yaxg in a nix environment from `nix-env -i yaxg-unstable` to just `nix-env -i yaxg`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91406
base-commit: 324c353ee3dff7f0d6050bc0043bad5cf74b20b3
