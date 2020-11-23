From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Mon, 23 Nov 2020 12:44:09 +0000
Message-ID: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dependencies such as GTK are widely used and set by both WMs and X
applications. Due to cascading effects, these paths can get quite long with many
duplicates, and exceed `PATH_MAX`. This is turn causes some applications to
break (e.g. `firejail` with recent security patches).

This patch makes the wrapper script test whether the entry is already in the
path, and extends the path only for new entries.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104665
base-commit: 46b8c00d0dce394e8b13c2644ce13c1b7f705d88
