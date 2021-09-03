From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave: add support for command line arguments
Date: Fri, 03 Sep 2021 14:18:48 +0000
Message-ID: <136591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136591
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add formal argument `commandLineArgs` to the brave derivation and append it
to the `gappsWrapperArgs` expected by the `wrapGAppsHook`. This adds some
flexibility to the wrapper creation of brave, and aligns with customization
avalible in other chromium derivation.

###### Motivation for this change
Switches are ubiquitous in chromium distributions, they are used to toggle flags, features, prefs and settings.  Though all of the configurations mentioned can be enabled through the browser itself, a majority are automatically persistent across restarts and may be deprecated or changed which makes debugging and tracking configurations diffucult. Switches have all the capabilities of other configuration interfaces can be used for virtually any purpose, while being ephemeral which aligns with reproducibility aspects with Nix (i.e any number of transformation of switches ending with the same command line should exhibit the same behavior)

Users can still set configurations dynamically through the browser, but the addition of the `commandLineArgs` parameter allows users to pass switches to the brave wrapper itself without creating another derivation which just overwrites the wrapper using `symlinkJoin` or `buildEnv`.

Note I use switches here to refer to a subset of arguments prefixed with '-', '--' or '/' in line with [definition by the chromium authors](https://chromium.googlesource.com/chromium/src/+/main/base/command_line.h#5). Other arguments do not benefits as much from this change as they should usually be managed imperatively by the user.
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136591
base-commit: 5942b67b0c3db3e01068c7f66e4f5bf3e00fc201
