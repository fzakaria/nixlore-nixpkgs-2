From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Thu, 04 Nov 2021 08:43:20 +0000
Message-ID: <144588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* buildGo117{Package,Module}: enable

    Required to bump Grafana to 8.2.3 in order to fix CVE-2021-41174.
    Building it works fine on both `x86_64-linux` and `aarch64-linux`, so
    the only blocker are incompatible hashes.

    As long as `buildGoModule` doesn't default to Go 1.17 without a
    coordinated update, this should be OK.

* grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174

  ChangeLogs:
  * https://github.com/grafana/grafana/releases/tag/v8.1.7
  * https://github.com/grafana/grafana/releases/tag/v8.2.0
  * https://github.com/grafana/grafana/releases/tag/v8.2.1
  * https://github.com/grafana/grafana/releases/tag/v8.2.2
  * https://github.com/grafana/grafana/releases/tag/v8.2.3

  Apart from a few new features, most notably is CVE-2021-41174[1]. Darwin
  is temporarily marked as unsupported because Go 1.17 doesn't support the
  Apple SDK versions used in `nixpkgs`.

  [1] https://nvd.nist.gov/vuln/detail/CVE-2021-41174

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144588
base-commit: c95f0d0fb03107bc70816ffe6421bc862b31497a
