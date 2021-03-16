From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] treewide: don't reference aliases in packages
Date: Tue, 16 Mar 2021 23:28:25 +0000
Message-ID: <116564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116564
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix building with `config.allowAliases = false;`.

The only package rebuilds this causes are because of removing references to `perlPackages.TestMore` in https://github.com/NixOS/nixpkgs/commit/e5deebdf53c25cc38a58fb0bf8d51f0548503a04. This does not affect the packages in any way because TestMore has been merged into Perl and the alias already defines it as `null`:

https://github.com/NixOS/nixpkgs/blob/496963f42819f4e20f5eea08da4c04b054aa4ce0/pkgs/top-level/perl-packages.nix#L23851
https://github.com/NixOS/nixpkgs/blob/496963f42819f4e20f5eea08da4c04b054aa4ce0/pkgs/top-level/perl-packages.nix#L23783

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116564
base-commit: 68d6ffc8d519df66dc2d233f8d8e71244b8a8529
