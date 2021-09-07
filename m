From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: fix update script
Date: Tue, 07 Sep 2021 16:33:16 +0000
Message-ID: <137002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137002
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`update_plugins` from `maintainers/scripts/pluginupdate.py` doesn't work with nix unstable running `pkgs/misc/vim-plugins/update.py` on master with nix unstable gives this error message:
```
error: '(with import <localpkgs> {};
       let
         inherit (vimUtils.override {inherit vim;}) buildVimPluginFrom2Nix;
         generated = callPackage /home/figsoda/.nixpkgs/pkgs/misc/vim-plugins/generated.nix {
           inherit buildVimPluginFrom2Nix;
         };
         hasChecksum = value: lib.isAttrs value && lib.hasAttrByPath ["src" "outputHash"] value;
         getChecksum = name: value:
           if hasChecksum value then {
             submodules = value.src.fetchSubmodules or false;
             sha256 = value.src.outputHash;
             rev = value.src.rev;
           } else null;
         checksums = lib.mapAttrs getChecksum generated;
       in lib.filterAttrs (n: v: v != null) checksums)' is not a valid URL
[...]
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137002
base-commit: 2d6d4f36074037117e3f35baed1f28b1aa83402b
