From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/displayManager: add XDG_SESSION_ID to systemd user environment
Date: Fri, 24 Jul 2020 12:09:26 +0000
Message-ID: <93764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93764
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a revamp of @misuzu's https://github.com/NixOS/nixpkgs/pull/67751, with SLiM changes omitted and xss-lock changes added.

###### Motivation for this change

xss-lock needs `XDG_SESSION_ID` to respond to `loginctl lock-session` (and possibly other session operations such as idle hint management). Tested with LightDM.

###### Things done

Add `XDG_SESSION_ID` to the list of imported environment variables when starting systemctl.

Inspired by home-manager, add `importVariables` configuration.

Set session to `XDG_SESSION_ID` when running xss-lock as a service.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93764
base-commit: ff904ab70ce55a5799de34e3fef58db92ec4f59b
