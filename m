From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/manual: doc of wait_until_succeeds timeout
Date: Wed, 20 Oct 2021 18:32:32 +0000
Message-ID: <142393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142393
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As part of writing a NixOS [test for Jibri](https://github.com/cleeyv/nixpkgs/blob/jibri/nixos/tests/jibri.nix) I used the `wait_until_succeeds` method in my testScript in a way that would plausibly result in the test running indefinitely if the condition for the method's test was not met. After reading the documentation of all the methods in the manual, I didn't find any that would give me the kind of timeout that I thought was called for, so I wrote one myself using the `timeout` command and a bash `until` loop to test the condition. After having done this, someone recommended that it may be worth adding this functionality to nixos/lib/test-driver/test-driver.py and when I went and looked at that file I saw that the `wait_until_succeeds` method already accepts a timeout parameter, but this functionality is not documented anywhere outside of the file itself! So in my Jibri test I replaced my custom timeout solution with the built-in one that had existed all along, and then decided to update the NixOS manual docs for the `wait_until_succeeds` method so that others won't have the same problem I did.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/142393
base-commit: 4be96dbda035972f60f9e0f386aaec2abd6f1cdb
