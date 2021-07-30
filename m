From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.system-monitor: fix system-monitor name collision
Date: Fri, 30 Jul 2021 21:34:40 +0000
Message-ID: <132170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132170
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`gnomeExtensions.system-monitor` used to point to "`system-monitor@paradoxxx.zero.gmail.com`" (repository [here](https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet)), which is manually packaged.
A change in the way `gnomeExtensions` was packaged made it point to "`System_Monitor@bghome.gmail.com`" (repository [here](https://github.com/elvetemedve/gnome-shell-extension-system-monitor), which is automatically packaged.

Normally the shared name would be caught in `collisions.json` if both were automatically packaged. Since one is manually packaged, it was missed.

This points `gnomeExtensions.system-monitor` to "system-monitor@paradoxxx.zero.gmail.com" and `gnomeExtensions.system-monitor-2` to "system-monitor@paradoxxx.zero.gmail.com".

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132170
base-commit: 04c25b81ac7cdd54384a123e60e2c936d69bd250
