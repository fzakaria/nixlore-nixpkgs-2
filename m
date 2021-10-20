From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Wed, 20 Oct 2021 18:55:00 +0000
Message-ID: <142396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
## Add `allure-pytest` to nixpkgs
## Add `allure-python-commons` to nixpkgs
## Add `allure-python-commons-test` to nixpkgs

###### Notes
~Tests are currently disabled.~
A few integration tests are being skipped.

I am not familiar with how `tox` tests are usually handled, but some lazy grepping shows some packages removing `tox.ini` completely, etc.

See [this issue](https://github.com/allure-framework/allure-python/issues/438) for more information

___
## Allure Python packages
I only added `allure-pytest` and `allure-python-commons`
There is also e.g. `allure-python-commons-test`, `allure-pytest-bdd`, etc.

I have added the packages required to get Allure reporting working for Pytest, and it seems to be collecting valid results, which are rendered nicely on Jenkins using the associated Allure plugin.

![image](https://user-images.githubusercontent.com/1847524/138602419-2d1f101b-51da-4c32-8538-e8c63800b6aa.jpeg)

___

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

cc @addict3d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142396
base-commit: e72721762071e6a696ef4579beb84e77b132b366
