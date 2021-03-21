From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] GNOME 40 fixups
Date: Sun, 21 Mar 2021 10:27:57 +0000
Message-ID: <117111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117111
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds vala 0.52 and bumps it as default.
Fixes building at-spi2-core.
Bumps glib.
Reverts glibmm back to 2.66.0 (most recent release, indicated by gnome as the intended release for 40, https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/40.rc/elements/core-deps/glibmm-2.4.bst). Potentially the correct thing would be renaming this package to glibmm-2.4, as by next release I would assume they'll be aiming for both to be used in parallel.
Reverts pangomm back to 2.46.0 (see previous comment and https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/40.rc/elements/core-deps/pangomm-1.4.bst). Potentially the better option would be renaming this package to pangomm-1.4

@jtojnar I was unclear on how fixup commits should be marked in this case, so if there's something to reword, please let me know.

Relevant to #117081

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
GitHub: https://github.com/NixOS/nixpkgs/pull/117111
base-commit: e24c84f8b87e8ee8eb49c8a36b8a46aa506e5f79
