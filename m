From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions: rename extensionUuid to uuid
Date: Sat, 03 Jul 2021 20:10:10 +0000
Message-ID: <129173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129173
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If you take a look at some manual packaged extensions they all have a variable called `uuid`, some examples:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/EasyScreenCast/default.nix#L28
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/appindicator/default.nix#L19
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/arcmenu/default.nix#L27
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/caffeine/default.nix#L14

Current usage since all packages had a `uuid`:

```
let
  extensions = [
    pkgs.gnomeExtensions.appindicator
    pkgs.gnomeExtensions.caffeine
    pkgs.gnomeExtensions.clock-override
    pkgs.gnomeExtensions.dash-to-dock
    pkgs.gnomeExtensions.dynamic-panel-transparency
    pkgs.gnomeExtensions.fuzzy-app-search
    pkgs.gnomeExtensions.unite
    pkgs.gnomeExtensions.window-is-ready-remover
  ];
in {
  home-manager.users.rhoriguchi.dconf.settings."org/gnome/shell".enabled-extensions = map (extension: extension.uuid) extensions;
}
```

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129173
base-commit: 5bcb49475fe467c3987cd4bfc7667d4fc781239a
