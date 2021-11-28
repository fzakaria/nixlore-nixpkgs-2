From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Sun, 28 Nov 2021 23:16:28 +0000
Message-ID: <147784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #147348, #138478, #129838, #108237, #140906, #101389, #140709, #101389

###### Things done

- Add `security.acme.defaults` and `security.acme.certs.<name>.inheritDefaults` options for easy setting of configuration across multiple certs. Additionally the following options have been moved into defaults: server, email, validMinDays and renewInterval.
- Add `security.acme.useRoot` to allow having cert files owned by root. This is a dirtier solution than using `LoadCredential` but the majority of people probably will use this regardless. It at least gives users the choice when it comes to the (quite niche) security concerns it raises. See #140709
- Always try a `lego renew` even if within validMinDays to check for revocation by CA. Errors are ignored if within validMinDays to respect #85794
- Always perform a `lego run` if the domainHash is changed, to resolve #140709 and work around go-acme/lego#1532 (which I plan to try and fix myself upstream).
- Modify `services.nginx.virtualHosts.<name>.acmeRoot` to accept null and subsequently support inheriting the webroot value from the new `security.acme.defaults`. The intention here is using `enableACME` with DNS-01 validation.
- Refactor of the test suite to reduce the number of configuration switches, remove old race condition workarounds and standardise test suite between Nginx and HTTPd whilst making it easier to add new web server tests in the future. It also covers the above `enableACME`+DNS-01 use case too. Total run time is 192 seconds on my system.
- Add `StartLimitIntervalSec=0` to avoid unwanted rate limiting (despite the `ConditionPathExists`) of the selfsigned cert management services.
- Updated the documentation on configuring DNS validation to use a service to generate the tsig key rather than some manual steps. This resolves #101389

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147784
base-commit: 4707331a3f5116064d3f5469920fb1b35ab8e210
