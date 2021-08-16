From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etesync: remove
Date: Mon, 16 Aug 2021 18:54:11 +0000
Message-ID: <134343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134343
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The python API etesync is actually an old deprecated version of the newer etebase-py (https://github.com/etesync/etebase-py), and is only used in the entire etesync repository as a dependency for etesync-dav.
For reference you can see here the tag transition and renaming here https://github.com/etesync/etebase-py/tags?after=v0.2.2 and here https://github.com/etesync/etebase-py/commit/dd44d9bc857c02b759076ca37e89a3b3dad8227f

I suggest the package should be removed since there is no reason anyone would use that specific version of the API when the newest version is already available in nixpkgs. It's also confusing having two packages with different names point to the same repository and have one be out-of-date; I naively thought the older version of the API had just been a name typo that had been left out-of-date in lieu of the newer renamed version, and was just a duplicate. But since it's an actual dependency and does have the correct name of the original package I think having it directly added to etesync-dav will stop future confusion and mistakes.

@Valodim let me know what you think or if anything should be changed

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134343
base-commit: 95323bd83fff05cb03013b8adf0996dcb23a5524
