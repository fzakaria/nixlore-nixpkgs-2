From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/redpanda: init
Date: Mon, 15 May 2023 13:15:25 +0000
Message-ID: <232042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232042
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add necessary binaries and make module for running Redpanda service.

I have followed Redpanda's documentation for [deploying on linux for production](https://docs.redpanda.com/docs/deploy/deployment-option/self-hosted/manual/production/production-deployment/) on an Ubuntu machine and tried to recreate with NixOS config. We add redpanda console as a separate service to be able to use it on a redpanda cluster without having to run redpanda service on the same machine as redpanda console service.

There was some confusion on my part since I was not able to build the already existing `redpanda-server` package, which I assume is just another way of adding the `redpanda` package like we do here.

**TODO's**
- [ ] Is the existing `redpanda-server` package the same as the new `redpanda` package we're adding here? Which one should be used?
- [ ] Avoid symlinking binaries that redpanda expects to exist in `/opt/redpanda` [like we do here](https://github.com/NixOS/nixpkgs/pull/232042/files#diff-e3a5dc4fe01322a91179cc1adc38993aabc8976766e0040eecef9de87ec7314eR154).
- [ ] Run as redpanda user.
- [ ] Make robust logic for restarting only the necessary nodes on cluster config change. Avoid restarting nodes simultaneously?
- [ ] Configure users and ACL's with NixOS config

**Nice to have**
- [ ] Include [rpk iotune](https://docs.redpanda.com/docs/reference/rpk/rpk-iotune/) in a smart way, e.g. run it only the first time a node is starting up (run if `io-config.yaml` don't exist).
- [ ] Enable [shell autocompletion](https://docs.redpanda.com/docs/reference/rpk/rpk-generate/rpk-generate-shell-completion/) for `redpanda-rpk`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232042
base-commit: 42bfe21cb089d04cfe5696eb14959113776de8e2
