From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkvtoolnix: fix GUI on darwin
Date: Fri, 13 Aug 2021 23:46:36 +0000
Message-ID: <133848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133848
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MKVToolNix GUI has been marked as unsupported on darwin since 88d7718a64d (mkvtoolnix-cli: fix build on darwin, 2017-03-13), but currently it builds without issues. It is when `mkvtoolnix-gui` is run that the window doesn't appear.

But I just stumbled upon this today:

https://github.com/NixOS/nixpkgs/blob/461466306ef3cef014c8ca4899879a77993b6f7d/pkgs/development/interpreters/octave/default.nix#L190-L193

So I picked the change, setting the environment variable `QT_MAC_WANTS_LAYER=1` fixes it and now the GUI runs on darwin too.

No icon in the dock though. I don't know how to fix that.

https://user-images.githubusercontent.com/238528/129427342-bf0667db-a005-4512-9940-d0aa0d6ccede.png

Tested on Big Sur.

###### Motivation for this change

mkvtoolnix with GUI support builds but was not running on Darwin.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133848
base-commit: 626cf2d0765a60dddda3b9bf3c8b103ba64a2178
