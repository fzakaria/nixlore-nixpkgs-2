From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] olive-editor: use wrapQtAppsHook
Date: Tue, 02 Jun 2020 06:27:36 +0000
Message-ID: <89345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking Issue: #65399

###### Motivation for this change
Olive editor complains about missing qt package and will not start (Wayland/SwayWM)
```
2020-06-03T08:05:18 [WARNING] Could not find the Qt platform plugin "xcb" in ""
2020-06-03T08:05:18 [FATAL] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    5089 abort (core dumped)  olive-editor
```
###### Things done
Added wrapQtAppsHook at the top of file and in mkDerivation

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89345
base-commit: 7729943b903f4de29874176be47ed2f05c94a50b
