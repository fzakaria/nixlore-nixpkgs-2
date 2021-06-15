From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use `uuid` attribute on gnome extensions
Date: Tue, 15 Jun 2021 09:50:26 +0000
Message-ID: <126921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126921
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 - The norm for extension uuids has been via the `uuid` attribute ([example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/appindicator/default.nix#L19)).
 - Semantically, `extension.uuid` makes more sense than `extension.extensionUuid`
 - Should probably deprecate `extensionUuid`

My current config looks like this
```
      enabled-extensions = with pkgs; [
          gnomeExtensions.caffeine.uuid
          pop-os-shell.uuid
          simply-workspaces.uuid
          gnomeExtensions.appindicator.uuid
          gnomeExtensions.just-perfection.extensionUuid # <- `uuid` doesn't exist on auto-generated derivation
        ];
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126921
base-commit: 874ef4b6c615eba5b22ddbdf0ecb77b73a3f0453
