From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ko: general improvements
Date: Fri, 20 Aug 2021 13:27:59 +0000
Message-ID: <134954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134954
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* exclude cmd/ko so the correct entrypoint is built

Current build outputs this warning on every command:
```
2021/08/20 13:53:46 NOTICE!
-----------------------------------------------------------------
Please install ko from github.com/google/ko.

For more information see:
   https://github.com/google/ko/issues/258
-----------------------------------------------------------------
```
* suppress GOROOT warnings during tests

Example of the warnings:
```
2021/08/20 13:21:20 NOTICE!
-----------------------------------------------------------------
ko and go have mismatched GOROOT:
    go/build.Default.GOROOT = "go"
    $(go env GOROOT) = "/nix/store/d358abhmxia8l28xhif8rjhb75cqzh37-go-1.16.7/share/go"

Inferring GOROOT="/nix/store/d358abhmxia8l28xhif8rjhb75cqzh37-go-1.16.7/share/go"

Run this to remove this warning:
    export GOROOT=$(go env GOROOT)

For more information see:
    https://github.com/google/ko/issues/106
-----------------------------------------------------------------
```
* add ldflags for smaller builds and version
  * 35MB -> 31MB
* add completion
* add changelog
* add long description
* added myself as a maintainer

@NickCao

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/134954
base-commit: 2b7e9a65a153a96d8bdba0da9e3afe1bf65e6f79
