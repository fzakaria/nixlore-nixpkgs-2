From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buf: 0.41.0 -> 0.43.2
Date: Sat, 19 Jun 2021 08:13:38 +0000
Message-ID: <127448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127448
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump buf to `0.43.2`

Also:

Fix new git tests
Add ldflags to slightly reduce binary size
Only install required binaries (See release assets, [release.bash](https://github.com/bufbuild/buf/blob/master/make/buf/scripts/release.bash#L78-L82), [brew.sh](https://github.com/bufbuild/buf/blob/master/make/buf/scripts/brew.sh#L23-L27))
```sh
# before
λ du result/bin
133504	result/bin
λ du result/bin/*
18956	result/bin/buf
3592	result/bin/ddiff
1768	result/bin/git-ls-files-unstaged
3668	result/bin/license-header
15252	result/bin/protoc-gen-buf-breaking
15252	result/bin/protoc-gen-buf-check-breaking
8432	result/bin/protoc-gen-buf-check-lint
8432	result/bin/protoc-gen-buf-lint
6956	result/bin/protoc-gen-go-api
6952	result/bin/protoc-gen-go-apiclient
6980	result/bin/protoc-gen-go-apiclientgrpc
6980	result/bin/protoc-gen-go-apiclienttwirp
6048	result/bin/protoc-gen-insertion-point-receiver
6048	result/bin/protoc-gen-insertion-point-writer
7204	result/bin/protoc-gen-proxy
7028	result/bin/spdx-go-data
3952	result/bin/storage-go-data

# after
λ du result/bin
59992	result/bin
λ du result/bin/*
17096	result/bin/buf
13792	result/bin/protoc-gen-buf-breaking
13796	result/bin/protoc-gen-buf-check-breaking
7652	result/bin/protoc-gen-buf-check-lint
7652	result/bin/protoc-gen-buf-lint
```
Maintainer: @raboof

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127448
base-commit: 353c081de2fc7193afb9cc176e3e36b66400e93a
