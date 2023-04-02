From: "camerondurham" <camerondurham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] earthly: 0.6.23 -> 0.7.2
Date: Sun, 02 Apr 2023 08:09:44 +0000
Message-ID: <224335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224335
X-GitHub-Login: camerondurham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

1. Excluded `./ast` and `./utils/deltautil` from build due to package not building with these
2. Excluded binary `earthly-shellrepeater` which appears to have been remove when moving from earthly 0.6.x to 0.7

Changelog for Earthly 0.7.2 in [earthly/earthly/CHANGELOG.md](https://github.com/earthly/earthly/blob/main/CHANGELOG.md#v072---2023-03-14)

I'm new to patching nix packages and am happy to revert on things I missed. Following as best I could from existing closed PRs bumping earthly in this repository: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+earthly+is%3Aclosed

Thanks!

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

#### Local Testing Details
```sh
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
cat report.json
{
    "blacklisted": [],
    "broken": [],
    "built": [],
    "extra-nixpkgs-config": null,
    "failed": [],
    "non-existant": [],
    "pr": null,
    "system": "aarch64-darwin",
    "tests": []
}
```
Build and run CLI locally on existing project using an Earthfile
```sh
nix-collect-garbage && nix-build -A earthly
ls ./result/bin
docker2earth     earthly          earthly-debugger

./result/bin/earthly --version
earthly version v0.7.2  darwin/arm64; macOS 13.3


NIX_BUILD_EARTHLY=~/nixpkgs/result/bin/earthly 

$NIX_BUILD_EARTHLY --ci +ci
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224335
base-commit: 681f30eaaef8d695766a56ed5e0a906a34f1da23
